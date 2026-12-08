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
;;;; package org.allbinary.business.time

(defclass Time (JObject)
  ((f_timeLong :initform nil)))

    
(defun Time.jnew_1 (l_time)
  (let ((this (make-instance 'Time)))
    (Time.jinit_1 this l_time)
    this))

(defun Time.jinit_1 (this l_time)
  (JR.overload (list
    (list (function Time.jinit_1__1) (list "?" "S"))
    (list (function Time.jinit_1__2) (list "?" "J"))) this l_time))

(defun Time.jinit_1__1 (this l_time)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_timeLong) l_time)))
  this)

    
(defun Time.jinit_1__2 (this l_time)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_timeLong) l_time)))
  this)

    
(unless (fboundp 'jm_getLong_0) (cl-defgeneric jm_getLong_0 (this)))
(cl-defmethod jm_getLong_0 ((this Time))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timeLong)))))

    
(unless (fboundp 'jm_getlong_0) (cl-defgeneric jm_getlong_0 (this)))
(cl-defmethod jm_getlong_0 ((this Time))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_longValue_0 (JR.lexicalField this 'f_timeLong))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this Time))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_getLong_0 this))))))


(JR.classPackage "Time" "org.allbinary.business.time")

