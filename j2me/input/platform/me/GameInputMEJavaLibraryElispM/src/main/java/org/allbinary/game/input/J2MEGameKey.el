;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.input

(defclass J2MEGameKey (Input)
  ())

    
(defun J2MEGameKey.jnew_2 (l_key l_keyName)
  (let ((this (make-instance 'J2MEGameKey)))
    (J2MEGameKey.jinit_2 this l_key l_keyName)
    this))

(defun J2MEGameKey.jinit_2 (this l_key l_keyName)
  (let (l_id l_inputFactory)
    (cl-block jreturn
        (progn (JR.superInit "Input" 2 this l_key l_keyName) nil)
        (setf l_id (jm_getId_0 this))
        (if (>= l_id 0)
            (progn
            (setf l_inputFactory (InputFactory.jm_getInstance_0))
            (jm_add_2 l_inputFactory l_id this)))))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this J2MEGameKey))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "J2MEGameKey: ") (JR.superCall (quote Input) (function jm_toString_0) this)))))))

    
(defun J2MEGameKey.jm_getString_1 (l_keyCode)
  (let (l_input)
    (cl-block jreturn
        (setf l_input (jm_getInstanceById_1 (InputFactory.jm_getInstance_0) l_keyCode))
        (if (not (null l_input))
            (progn
            (cl-return-from jreturn (jm_getName_0 l_input)))
            (progn
            (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))))
(JR.inheritStatics "J2MEGameKey" "Input")


(JR.classPackage "J2MEGameKey" "org.allbinary.game.input")

