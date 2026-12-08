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
;;;; package org.allbinary.media.audio

(defclass SoundsFactoryInterface (JObject)
  ())

(defun SoundsFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'SoundsFactoryInterface)))
    (SoundsFactoryInterface.jinit_0 this)
    this))

(defun SoundsFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this SoundsFactoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "init")))

    
(unless (fboundp 'jm_getSoundInterfaceArray_0) (cl-defgeneric jm_getSoundInterfaceArray_0 (this)))
(cl-defmethod jm_getSoundInterfaceArray_0 ((this SoundsFactoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSoundInterfaceArray")))

    
(unless (fboundp 'jm_setInitialized_1) (cl-defgeneric jm_setInitialized_1 (this p1)))
(cl-defmethod jm_setInitialized_1 ((this SoundsFactoryInterface) l_initialized)
  (JR.throw (JR.newException "AbstractMethodError" "setInitialized")))

    
(unless (fboundp 'jm_isInitialized_0) (cl-defgeneric jm_isInitialized_0 (this)))
(cl-defmethod jm_isInitialized_0 ((this SoundsFactoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isInitialized")))


(JR.classPackage "SoundsFactoryInterface" "org.allbinary.media.audio")

