import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nexus2050/models/ad_model.dart';
import 'package:nexus2050/services/ad_service.dart';
import 'package:nexus2050/theme/app_colors.dart';

/// Screen for creating a new notice board ad.
class CreateAdScreen extends StatefulWidget {
  const CreateAdScreen({super.key});

  @override
  State<CreateAdScreen> createState() => _CreateAdScreenState();
}

class _CreateAdScreenState extends State<CreateAdScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  final List<XFile> _selectedImages = [];
  XFile? _selectedVideo;

  final AdService _adService = AdService.instance;

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _pickImages() async {
    if (_selectedImages.length >= 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Maximum 10 photos allowed'),
          backgroundColor: AppColors.neonMagenta,
        ),
      );
      return;
    }

    final remaining = 10 - _selectedImages.length;
    final picked = await _picker.pickMultiImage(
      maxWidth: 1200,
      maxHeight: 1200,
      imageQuality: 80,
      limit: remaining,
    );

    if (picked.isNotEmpty && mounted) {
      setState(() {
        _selectedImages.addAll(picked);
      });
    }
  }

  Future<void> _pickVideo() async {
    final picked = await _picker.pickVideo(
      source: ImageSource.gallery,
      maxDuration: const Duration(minutes: 5),
    );

    if (picked != null && mounted) {
      setState(() {
        _selectedVideo = picked;
      });
    }
  }

  void _removeImage(int index) {
    setState(() {
      _selectedImages.removeAt(index);
    });
  }

  void _removeVideo() {
    setState(() {
      _selectedVideo = null;
    });
  }

  Future<void> _submitAd() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedImages.isEmpty && _selectedVideo == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please add at least one photo or video'),
          backgroundColor: AppColors.neonMagenta,
        ),
      );
      return;
    }

    final ad = AdModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      price: double.tryParse(_priceController.text.trim()) ?? 0,
      description: _descriptionController.text.trim(),
      location: _locationController.text.trim(),
      imagePaths: _selectedImages.map((f) => f.path).toList(),
      videoPath: _selectedVideo?.path,
      createdAt: DateTime.now(),
      viewCount: 0,
    );

    _adService.addAd(ad);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('\u1014\u102c\u1019\u1014\u103a\u1014\u102d\u102f\u1014\u103a\u1014\u102c\u1014\u103a\u1002\u102d\u1002\u103a'),
          backgroundColor: AppColors.neonCyan,
        ),
      );
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('Create New Ad'),
        centerTitle: true,
        backgroundColor: AppColors.darkSurface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _buildTextField(
              controller: _titleController,
              label: 'Title',
              hint: 'Enter ad title',
              icon: Icons.title,
              validator: (v) => v == null || v.isEmpty ? 'Title is required' : null,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _priceController,
              label: 'Price (MMK)',
              hint: '0',
              icon: Icons.attach_money,
              keyboardType: TextInputType.number,
              validator: (v) => v == null || v.isEmpty ? 'Price is required' : null,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _descriptionController,
              label: 'Description',
              hint: 'Describe your item',
              icon: Icons.description,
              maxLines: 3,
              validator: (v) => v == null || v.isEmpty ? 'Description is required' : null,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _locationController,
              label: 'Location',
              hint: 'City or area',
              icon: Icons.location_on,
              validator: (v) => v == null || v.isEmpty ? 'Location is required' : null,
            ),
            const SizedBox(height: 24),
            _buildMediaSection(),
            const SizedBox(height: 24),
            _buildPostButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: AppColors.neonCyan),
            const SizedBox(width: 8),
            Text(
              label,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.textPrimary,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          style: const TextStyle(color: AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: AppColors.textDisabled.withValues(alpha: 0.6)),
            filled: true,
            fillColor: AppColors.darkSurfaceVariant,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.neonCyan.withValues(alpha: 0.3)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.neonCyan, width: 2),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.textDisabled.withValues(alpha: 0.3)),
            ),
          ),
          validator: validator,
        ),
      ],
    );
  }

  Widget _buildMediaSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.photo_library, size: 20, color: AppColors.neonCyan),
            const SizedBox(width: 8),
            Text(
              'Media',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.textPrimary,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildPickButton(
                label: '\ud83e\uddf7 Add Photos',
                icon: Icons.add_a_photo,
                onPressed: _pickImages,
                color: AppColors.neonCyan,
                count: _selectedImages.length,
                maxCount: 10,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildPickButton(
                label: '\ud83e\udda5 Add Video',
                icon: Icons.videocam,
                onPressed: _pickVideo,
                color: AppColors.neonMagenta,
                count: _selectedVideo != null ? 1 : 0,
                maxCount: 1,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (_selectedImages.isNotEmpty) ...[
          Text(
            'Photos (${_selectedImages.length}/10)',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _selectedImages.length,
              itemBuilder: (context, index) {
                return Stack(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 8),
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: FileImage(File(_selectedImages[index].path)),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: GestureDetector(
                        onTap: () => _removeImage(index),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: AppColors.neonMagenta,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            size: 16,
                            color: AppColors.darkBackground,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
        if (_selectedVideo != null) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.neonMagenta.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.neonMagenta.withValues(alpha: 0.5),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.videocam,
                  color: AppColors.neonMagenta,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Video Selected',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Text(
                        _selectedVideo!.name,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: AppColors.neonMagenta),
                  onPressed: _removeVideo,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildPickButton({
    required String label,
    required IconData icon,
    required VoidCallback onPressed,
    required Color color,
    required int count,
    required int maxCount,
  }) {
    return FilledButton.icon(
      onPressed: count >= maxCount ? null : onPressed,
      icon: Icon(icon, color: AppColors.darkBackground),
      label: Text(label, style: const TextStyle(color: AppColors.darkBackground)),
      style: FilledButton.styleFrom(
        backgroundColor: color,
        disabledBackgroundColor: color.withValues(alpha: 0.4),
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
    );
  }

  Widget _buildPostButton() {
    return FilledButton.icon(
      onPressed: _submitAd,
      icon: const Icon(Icons.post_add, color: AppColors.darkBackground),
      label: const Text(
        'Post Ad',
        style: TextStyle(color: AppColors.darkBackground, fontSize: 16),
      ),
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.neonCyan,
        padding: const EdgeInsets.symmetric(vertical: 18),
      ),
    );
  }
}
