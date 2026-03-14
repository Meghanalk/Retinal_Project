using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using XnaFan.ImageComparison;

namespace SecureDataStorage
{
    internal class KNNs
    {
        public KNNs()
        {
        }

        /// <summary>
        /// Calculates the Euclidean Distance Measure between two data points
        /// </summary>
        /// <param name="X">An array with the values of an object or datapoint</param>
        /// <param name="Y">An array with the values of an object or datapoint</param>
        /// <returns>Returns the Euclidean Distance Measure Between Points X and Points Y</returns>
        public static double EuclideanDistance(double[] X, double[] Y)
        {
            int count = 0;

            double distance = 0.0;

            double sum = 0.0;


            if (X.GetUpperBound(0) != Y.GetUpperBound(0))
            {
                throw new System.ArgumentException("the number of elements in X must match the number of elements in Y");
            }
            else
            {
                count = X.Length;
            }

            for (int i = 0; i < count; i++)
            {
                sum = sum + Math.Pow(Math.Abs(X[i] - Y[i]), 2);
            }

            distance = Math.Sqrt(sum);

            return distance;
        }

        public static int EuclideanDistance(List<string> x,string fn)
        {
            int pdist = 0;

            string loc = @"C:\Users\megha\Downloads\Retinal Disorder\Finalcopy\Code";
            for (int i=0;i<x.Count;i++)
            {
                int difference = (int)(ImageTool.GetPercentageDifference(loc+(@"\TrainedImages\") + (x[i]), loc+(@"\RetinalImage\") + (fn)) * 100);
                if (difference != 0)
                {
                    pdist++;
                }
                else
                {
                    break;
                }
            }
            List<string> fnames = new List<string>();
            int fCount = Directory.GetFiles(loc+(@".\TrainedImages\"), "*", SearchOption.TopDirectoryOnly).Length;
            
            DirectoryInfo d = new DirectoryInfo(loc+(@".\TrainedImages\"));
            FileInfo[] Files = d.GetFiles("*"); //Getting All files
            string str = "";
            foreach (FileInfo file in Files)
            {
                fnames.Add(file.Name);
            }
            return pdist;
        }

        /// <summary>
        /// Calculates the Minkowski Distance Measure between two data points
        /// </summary>
        /// <param name="X">An array with the values of an object or datapoint</param>
        /// <param name="Y">An array with the values of an object or datapoint</param>
        /// <returns>Returns the Minkowski Distance Measure Between Points X and Points Y</returns>
        public static double ChebyshevDistance(double[] X, double[] Y)
        {
            int count = 0;

            if (X.GetUpperBound(0) != Y.GetUpperBound(0))
            {
                throw new System.ArgumentException("the number of elements in X must match the number of elements in Y");
            }
            else
            {
                count = X.Length;
            }
            double[] sum = new double[count];

            for (int i = 0; i < count; i++)
            {
                sum[i] = Math.Abs(X[i] - Y[i]);
            }
            double max = double.MinValue;
            foreach (double num in sum)
            {
                if (num > max)
                {
                    max = num;
                }
            }
            return max;
        }
        /// <summary>
        /// Calculates the Manhattan Distance Measure between two data points
        /// </summary>
        /// <param name="X">An array with the values of an object or datapoint</param>
        /// <param name="Y">An array with the values of an object or datapoint</param>
        /// <returns>Returns the Manhattan Distance Measure Between Points X and Points Y</returns>
        public static double ManhattanDistance(double[] X, double[] Y)
        {
            int count = 0;

            double distance = 0.0;

            double sum = 0.0;


            if (X.GetUpperBound(0) != Y.GetUpperBound(0))
            {
                throw new System.ArgumentException("the number of elements in X must match the number of elements in Y");
            }
            else
            {
                count = X.Length;
            }

            for (int i = 0; i < count; i++)
            {
                sum = sum + Math.Abs(X[i] - Y[i]);
            }

            distance = sum;

            return distance;
        }
    }
}