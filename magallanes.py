import numpy as np
import pandas as pd
import matplotlib.pyplot as plt


df= pd.read.csv('magallanes.csv')

plt.hexbin(df['G-W1'], df['Gmag'], gridsize=50, cmap='Blues')
plt.colorbar(label='Indice de color')
plt.xlabel('G-W1')
plt.ylabel('Gmag')
plt.title('Indice de color Optico-Infrarrojo')
plt.savefig('magallanes.png')
plt.show()

print("Imagen magallanes.png generada.")
