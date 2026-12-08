;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.input

(defclass AndroidGameKey (Input)
  ())

    
(defun AndroidGameKey.jnew_2 (l_keyCode l_name)
  (let ((this (make-instance 'AndroidGameKey)))
    (AndroidGameKey.jinit_2 this l_keyCode l_name)
    this))

(defun AndroidGameKey.jinit_2 (this l_keyCode l_name)
  (let (l_inputFactory)
    (cl-block jreturn
        (progn (JR.superInit "Input" 2 this l_keyCode l_name) nil)
        (setf l_inputFactory (InputFactory.jm_getInstance_0))
        (setf (aref (slot-value l_inputFactory 'f_inputIntegerArray) (jm_getId_0 this)) this)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this AndroidGameKey))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.concat "AndroidGameKey: " (JR.superCall (quote Input) (function jm_toString_0) this))))))

    
(defun AndroidGameKey.jm_getString_1 (l_keyCode)
  (let (l_input)
    (cl-block jreturn
        (setf l_input (jm_getInstanceById_1 (InputFactory.jm_getInstance_0) l_keyCode))
        (if (not (null l_input))
            (progn
            (cl-return-from jreturn (jm_getName_0 l_input)))
            (progn
            (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))))
(JR.inheritStatics "AndroidGameKey" "Input")


(JR.classPackage "AndroidGameKey" "org.allbinary.game.input")

