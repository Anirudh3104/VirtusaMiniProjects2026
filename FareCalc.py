# FareCalc - CityCab Travel Optimizer
class FareCalculator:

    vehicle_Rates = {
        'economy': 10,
        'premium': 18,
        'suv':     25
    }

    Surge_Multiplier = 1.5
    surge_Start = 17   # 5 PM
    surge_End = 20   # 8 PM

    Min_Km = 1
    Max_Km = 100

    def __init__(self, km, vehicle_type, hour):
        self.km           = km
        self.vehicle_type = vehicle_type.strip().lower()  # normalize input
        self.hour         = hour

    def is_valid_vehicle(self):
        return self.vehicle_type in self.vehicle_Rates

    def is_valid_km(self):
        return self.Min_Km <= self.km <= self.Max_Km

    def is_valid_hour(self):
        return 0 <= self.hour <= 23

    def validate(self):
        """Returns a list of error messages. Empty list means all inputs are valid."""
        errors = []

        if not self.is_valid_km():
            errors.append(f"Distance must be between {self.Min_Km} km and {self.Max_Km} km. You entered: {self.km} km.")

        if not self.is_valid_hour():
            errors.append(f"Hour must be between 0 and 23. You entered: {self.hour}.")

        if not self.is_valid_vehicle():
            available = ', '.join(v.capitalize() for v in self.vehicle_Rates.keys())
            errors.append(f"'{self.vehicle_type.upper()}' is not available. Choose from: {available}.")

        return errors

    def calculate_fare(self):
        rate      = self.vehicle_Rates[self.vehicle_type]
        base_fare = self.km * rate
        is_surge  = self.surge_Start <= self.hour <= self.surge_End
        multiplier = self.Surge_Multiplier if is_surge else 1.0
        final_fare = base_fare * multiplier
        return base_fare, is_surge, multiplier, final_fare

    def print_receipt(self):
        base_fare, is_surge, multiplier, final_fare = self.calculate_fare()
        display_name = self.vehicle_type.capitalize()

        print("\n" + "=" * 37)
        print("        CITYCAB - PRICE RECEIPT")
        print("=" * 37)
        print(f"  Vehicle Type  : {display_name}")
        print(f"  Distance      : {self.km} km")
        print(f"  Rate          : Rs. {self.vehicle_Rates[self.vehicle_type]} / km")
        print(f"  Base Fare     : Rs. {base_fare:.2f}")
        print(f"  Hour          : {self.hour}:00")
        if is_surge:
            print(f"  Surge Pricing : {multiplier}x  (Peak Hours: 5PM - 8PM)")
        else:
            print(f"  Surge Pricing : None  (Off-Peak)")
        print("-" * 37)
        print(f"  TOTAL ESTIMATE: Rs. {final_fare:.2f}")
        print("=" * 37)


# --- Main Program ---
def main():
    available = ', '.join(v.capitalize() for v in FareCalculator.vehicle_Rates.keys())

    print("=" * 37)
    print("     Welcome to CityCab FareCalc")
    print("=" * 37)
    print(f"  Available Vehicles : {available}")
    print(f"  Distance Range     : {FareCalculator.Min_Km} - {FareCalculator.Max_Km} km")
    print(f"  Surge Hours        : 5 PM - 8 PM (1.5x)")
    print("=" * 37 + "\n")

    km           = float(input("Enter distance (km)      : "))
    vehicle_type = input("Enter vehicle type       : ")
    hour         = int(input("Enter hour of day (0-23) : "))

    cab  = FareCalculator(km, vehicle_type, hour)
    errors = cab.validate()

    if errors:
        print("\n[ERROR] Could not process your request:")
        for err in errors:
            print(f"  - {err}")
    else:
        cab.print_receipt()


main()