;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.media.audio

(defclass TimeBaseInterface (JObject)
  ())

(defun TimeBaseInterface.jnew_0 ()
  (let ((this (make-instance 'TimeBaseInterface)))
    (TimeBaseInterface.jinit_0 this)
    this))

(defun TimeBaseInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getTimeBase_0) (cl-defgeneric jm_getTimeBase_0 (this)))
(cl-defmethod jm_getTimeBase_0 ((this TimeBaseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTimeBase")))

    
(unless (fboundp 'jm_setTimeBase_1) (cl-defgeneric jm_setTimeBase_1 (this p1)))
(cl-defmethod jm_setTimeBase_1 ((this TimeBaseInterface) l_timeBase)
  (JR.throw (JR.newException "AbstractMethodError" "setTimeBase")))


(JR.classPackage "TimeBaseInterface" "org.allbinary.media.audio")

