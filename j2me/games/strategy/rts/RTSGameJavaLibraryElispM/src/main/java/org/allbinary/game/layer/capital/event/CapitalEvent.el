;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.capital.event

(defclass CapitalEvent (AllBinaryEventObject)
  ((f_value :initform 0)))

    
(defun CapitalEvent.jnew_1 (l_anyType)
  (let ((this (make-instance 'CapitalEvent)))
    (CapitalEvent.jinit_1 this l_anyType)
    this))

(defun CapitalEvent.jinit_1 (this l_anyType)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_anyType)
     nil)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this CapitalEvent))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.unescape "CapitalEvent: Value: \\n"))
        (jm_appendint_1 l_stringBuffer (jm_getValue_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getValue_0) (cl-defgeneric jm_getValue_0 (this)))
(cl-defmethod jm_getValue_0 ((this CapitalEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_value)))))

    
(unless (fboundp 'jm_setValue_1) (cl-defgeneric jm_setValue_1 (this p1)))
(cl-defmethod jm_setValue_1 ((this CapitalEvent) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_value) l_value))))
(JR.inheritStatics "CapitalEvent" "AllBinaryEventObject")


(JR.classPackage "CapitalEvent" "org.allbinary.game.layer.capital.event")

