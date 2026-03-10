class ChoiOkosDensity {

  static double rhoProtein(double T){
    return 1.3299e3 - (0.5184 * T);
  }

  static double rhoFat(double T){
    return 9.2559e2 - (0.41757 * T);
  }

  static double rhoCarb(double T){
    return 1.5991e3 - (0.31046 * T);
  }

  static double rhoFiber(double T){
    return 1.3115e3 - (0.36589 * T);
  }

  static double rhoAsh(double T){
    return 2.4238e3 - (0.28063 * T);
  }

  static double rhoWater(double T){
    return 9.9718e2 + (0.31439 * T) - (0.0037574 * T * T);
  }

  static double calcular(
    double T,
    double protein,
    double fat,
    double carb,
    double fiber,
    double ash,
    double water,
  ){

    double sum =
      protein / rhoProtein(T) +
      fat / rhoFat(T) +
      carb / rhoCarb(T) +
      fiber / rhoFiber(T) +
      ash / rhoAsh(T) +
      water / rhoWater(T);

    return 1 / sum;
  }

}