with emp_dept_sal as (
    select dname,sum(sal) as dept_wise_sal from {{ ref("emp_details")}}
    group by dname
)
select * from emp_dept_sal