using System;
using System.Collections.Generic;
using System.Linq;
using System.Linq.Expressions;
using System.Text;
using System.Threading.Tasks;

namespace DP.Data
{
    public interface IRepository<T> where T : class
    {
        IEnumerable<T> GetAll();
        IEnumerable<T> GetBy(Expression<Func<T, bool>> predicate);
        T GetById(int Id);
        void Add(T entity);
        void Update(T entity);
        void Delete(T entity);
        void Delete(int Id);
        void Detach(T entity);
    }
}
