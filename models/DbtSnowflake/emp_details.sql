with emp_source as (
    select empno,ename,sal,deptno from {{ source("EMP_DEPT","emp")}}
),
dept_source as (
    select deptno,dname from {{ source("EMP_DEPT","dept")}}
),
final as (
    select e.ename,e.sal,e.deptno,d.dname from emp_source e inner join dept_source d
    on e.deptno=d.deptno
)

select * from final