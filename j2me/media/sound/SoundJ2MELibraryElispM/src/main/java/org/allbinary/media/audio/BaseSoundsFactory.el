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

(defclass BaseSoundsFactory (JObject)
  ((f_initialized :initform nil)))

(JR.registerInterfaces (quote BaseSoundsFactory) (quote (SoundsFactoryInterface )))

(defun BaseSoundsFactory.jnew_0 ()
  (let ((this (make-instance 'BaseSoundsFactory)))
    (BaseSoundsFactory.jinit_0 this)
    this))

(defun BaseSoundsFactory.jinit_0 (this)
    
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this BaseSoundsFactory))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSoundInterfaceArray_0) (cl-defgeneric jm_getSoundInterfaceArray_0 (this)))
(cl-defmethod jm_getSoundInterfaceArray_0 ((this BaseSoundsFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.newArray nil 0)))))

    
(unless (fboundp 'jm_setInitialized_1) (cl-defgeneric jm_setInitialized_1 (this p1)))
(cl-defmethod jm_setInitialized_1 ((this BaseSoundsFactory) l_initialized)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_initialized) l_initialized))))

    
(unless (fboundp 'jm_isInitialized_0) (cl-defgeneric jm_isInitialized_0 (this)))
(cl-defmethod jm_isInitialized_0 ((this BaseSoundsFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_initialized)))))
(JR.inheritStatics "BaseSoundsFactory" "SoundsFactoryInterface")


(JR.classPackage "BaseSoundsFactory" "org.allbinary.media.audio")

