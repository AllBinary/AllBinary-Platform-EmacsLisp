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
;;;; package org.allbinary.input.automation.module.generic.configuration

(defclass GenericModuleConfigurationInterface (JObject)
  ())

(defun GenericModuleConfigurationInterface.jnew_0 ()
  (let ((this (make-instance 'GenericModuleConfigurationInterface)))
    (GenericModuleConfigurationInterface.jinit_0 this)
    this))

(defun GenericModuleConfigurationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getSelectedGenericProfile_0) (cl-defgeneric jm_getSelectedGenericProfile_0 (this)))
(cl-defmethod jm_getSelectedGenericProfile_0 ((this GenericModuleConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSelectedGenericProfile")))

    
(unless (fboundp 'jm_setSelectedGenericProfile_1) (cl-defgeneric jm_setSelectedGenericProfile_1 (this p1)))
(cl-defmethod jm_setSelectedGenericProfile_1 ((this GenericModuleConfigurationInterface) l_selectedGenericProfile)
  (JR.throw (JR.newException "AbstractMethodError" "setSelectedGenericProfile")))


(JR.classPackage "GenericModuleConfigurationInterface" "org.allbinary.input.automation.module.generic.configuration")

