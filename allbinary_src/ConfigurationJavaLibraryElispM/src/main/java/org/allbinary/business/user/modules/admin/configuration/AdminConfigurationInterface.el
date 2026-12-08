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
;;;; package org.allbinary.business.user.modules.admin.configuration

(defclass AdminConfigurationInterface (JObject)
  ())

(defun AdminConfigurationInterface.jnew_0 ()
  (let ((this (make-instance 'AdminConfigurationInterface)))
    (AdminConfigurationInterface.jinit_0 this)
    this))

(defun AdminConfigurationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_write_0) (cl-defgeneric jm_write_0 (this)))
(cl-defmethod jm_write_0 ((this AdminConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "write")))

    
(unless (fboundp 'jm_getContextConfigurationInterface_0) (cl-defgeneric jm_getContextConfigurationInterface_0 (this)))
(cl-defmethod jm_getContextConfigurationInterface_0 ((this AdminConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getContextConfigurationInterface")))

    
(unless (fboundp 'jm_setContextConfigurationInterface_1) (cl-defgeneric jm_setContextConfigurationInterface_1 (this p1)))
(cl-defmethod jm_setContextConfigurationInterface_1 ((this AdminConfigurationInterface) l_contextConfigurationInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setContextConfigurationInterface")))


(JR.classPackage "AdminConfigurationInterface" "org.allbinary.business.user.modules.admin.configuration")

