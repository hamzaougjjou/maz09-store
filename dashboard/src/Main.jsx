import React from 'react';
import Header from './components/Header';
import { useSelector } from 'react-redux';
function Main() {


    const Auth = useSelector(state => state.Auth);

    if (Auth.error && !Auth.loading) {
        navigate('/login');

    }


    if ( Auth.loading || !Auth.token ) {
        return  null;
    }


    return (
        <div className='px-0'>
            <Header />
        </div>
    );
}

export default Main