;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify

(defclass AppTest (JObject)
  ())

(defun AppTest.jnew_0 ()
  (let ((this (make-instance 'AppTest)))
    (AppTest.jinit_0 this)
    this))

(defun AppTest.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_testAddition_0) (cl-defgeneric jm_testAddition_0 (this)))
(cl-defmethod jm_testAddition_0 ((this AppTest))
  (let ()
    (cl-block jreturn
        (Assertions.jm_assertEquals_2 2 (JR.i32 (+ 1 1))))))

    
(unless (fboundp 'jm_testStringEquality_0) (cl-defgeneric jm_testStringEquality_0 (this)))
(cl-defmethod jm_testStringEquality_0 ((this AppTest))
  (let (l_expected l_actual)
    (cl-block jreturn
        (setf l_expected "Hello World!")
        (setf l_actual "Hello World!")
        (Assertions.jm_assertEquals_2 l_expected l_actual))))

    
(unless (fboundp 'jm_testBooleanAssertions_0) (cl-defgeneric jm_testBooleanAssertions_0 (this)))
(cl-defmethod jm_testBooleanAssertions_0 ((this AppTest))
  (let ()
    (cl-block jreturn
        (Assertions.jm_assertTrue_1 t)
        (Assertions.jm_assertFalse_1 nil))))



