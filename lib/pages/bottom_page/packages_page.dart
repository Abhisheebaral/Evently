import 'package:material_ui/material_ui.dart';
import '../../models/package_model.dart';

class PackagesPage extends StatelessWidget {
  const PackagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Text(
          'EVENT PACKAGES',
          style: TextStyle(
            fontSize: 12,
            color: colors.tertiary,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Find your starting point',
          style: TextStyle(
            fontSize: 28,
            color: colors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Every package includes styling and setup. Add decorations later from your folio.',
          style: TextStyle(fontSize: 14, color: Colors.black54, height: 1.5),
        ),
        const SizedBox(height: 16),

        Text(
          '${dummyPackages.length} packages',
          style: const TextStyle(fontSize: 13, color: Colors.black54),
        ),
        const SizedBox(height: 14),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: dummyPackages.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            mainAxisExtent: 360,
          ),
          itemBuilder: (context, index) =>
              _buildPackageCard(context, dummyPackages[index]),
        ),
      ],
    );
  }

  Widget _buildPackageCard(BuildContext context, PackageModel item) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // arch shaped photo
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(200),
                bottom: Radius.circular(8),
              ),
              child: Image.asset(
                item.image,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            item.category.toUpperCase(),
            style: TextStyle(
              fontSize: 10,
              color: colors.tertiary,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            item.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 15,
              color: colors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(item.price, style: const TextStyle(fontSize: 12)),
          Text(
            item.guests,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text('View', style: TextStyle(color: colors.primary)),
              const SizedBox(width: 6),
              Icon(Icons.arrow_forward, size: 16, color: colors.primary),
            ],
          ),
        ],
      ),
    );
  }
}