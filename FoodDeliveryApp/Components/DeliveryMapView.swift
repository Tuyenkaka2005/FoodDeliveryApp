import SwiftUI
import MapKit

struct DeliveryMapView: View {

    // Restaurant pin (Hoàn Kiếm, Hà Nội)
    private let restaurantCoord = CLLocationCoordinate2D(
        latitude: 21.0285,
        longitude: 105.8542
    )

    // User pin (nearby)
    private let userCoord = CLLocationCoordinate2D(
        latitude: 21.0320,
        longitude: 105.8580
    )

    @State private var position: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 21.0300, longitude: 105.8560),
            span: MKCoordinateSpan(latitudeDelta: 0.012, longitudeDelta: 0.012)
        )
    )

    var body: some View {
        Map(position: $position) {

            // Restaurant annotation
            Annotation("Nhà hàng", coordinate: restaurantCoord) {
                VStack(spacing: 4) {
                    ZStack {
                        Circle()
                            .fill(.orange)
                            .frame(width: 36, height: 36)
                        Image(systemName: "fork.knife")
                            .foregroundStyle(.white)
                            .font(.system(size: 16, weight: .semibold))
                    }
                    Image(systemName: "triangle.fill")
                        .foregroundStyle(.orange)
                        .font(.system(size: 8))
                        .rotationEffect(.degrees(180))
                        .offset(y: -4)
                }
            }

            // User annotation
            Annotation("Bạn", coordinate: userCoord) {
                VStack(spacing: 4) {
                    ZStack {
                        Circle()
                            .fill(.blue)
                            .frame(width: 36, height: 36)
                        Image(systemName: "house.fill")
                            .foregroundStyle(.white)
                            .font(.system(size: 16, weight: .semibold))
                    }
                    Image(systemName: "triangle.fill")
                        .foregroundStyle(.blue)
                        .font(.system(size: 8))
                        .rotationEffect(.degrees(180))
                        .offset(y: -4)
                }
            }
        }
        .mapControls {
            MapCompass()
            MapZoomStepper()
            MapUserLocationButton()
        }
        .mapStyle(.standard(elevation: .realistic))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
