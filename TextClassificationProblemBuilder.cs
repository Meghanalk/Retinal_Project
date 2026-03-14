using libsvm;
using System;
using System.Collections.Generic;
using System.Linq;

namespace SecureDataStorage
{
    internal class TextClassificationProblemBuilder
    {
        public TextClassificationProblemBuilder()
        {
        }


        public svm_problem CreateProblem(IEnumerable<string> x, double[] y, IReadOnlyList<string> diseasedataset)
        {
            return new svm_problem
            {
                y = y,
                x = x.Select(xVector => CreateNode(xVector, diseasedataset)).ToArray(),
                l = y.Length
            };
        }

        public static svm_node[] CreateNode(string x, IReadOnlyList<string> diseasedataset)
        {
            var node = new List<svm_node>(diseasedataset.Count);

            string[] words = x.Split(new[] { ' ', '\t' }, StringSplitOptions.RemoveEmptyEntries);

            for (int i = 0; i < diseasedataset.Count; i++)
            {
                int occurenceCount = words.Count(s => String.Equals(s, diseasedataset[i], StringComparison.OrdinalIgnoreCase));
                if (occurenceCount == 0)
                    continue;

                node.Add(new svm_node
                {
                    index = i + 1,
                    value = occurenceCount
                });
            }

            return node.ToArray();
        }
    }
}