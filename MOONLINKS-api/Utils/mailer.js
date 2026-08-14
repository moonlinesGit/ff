const nodemailer = require('nodemailer');

const transporter = nodemailer.createTransport({
    service: 'gmail',
    auth: {
        user: process.env.GMAIL_USER, 
        pass: process.env.GMAIL_APP_PASSWORD
    }
});

const sendMail = async ({to, subject, text, html}) => {
    try {
        const info = await transporter.sendMail({
            from: process.env.GMAIL_USER,
            to,
            subject,
            text,
            html
        });
        console.log('Email sent: ', info.response);
        return info;
    } catch (err) {
        console.error('Error sending email: ', err);
        throw err;
    }
};

module.exports = { sendMail };
