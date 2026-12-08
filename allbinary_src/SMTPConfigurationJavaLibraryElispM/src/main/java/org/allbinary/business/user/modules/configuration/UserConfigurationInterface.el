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
;;;; package org.allbinary.business.user.modules.configuration

(defclass UserConfigurationInterface (JObject)
  ())

(defun UserConfigurationInterface.jnew_0 ()
  (let ((this (make-instance 'UserConfigurationInterface)))
    (UserConfigurationInterface.jinit_0 this)
    this))

(defun UserConfigurationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getUserEmailConfigurationInterface_0) (cl-defgeneric jm_getUserEmailConfigurationInterface_0 (this)))
(cl-defmethod jm_getUserEmailConfigurationInterface_0 ((this UserConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getUserEmailConfigurationInterface")))

    
(unless (fboundp 'jm_setUserEmailConfigurationInterface_1) (cl-defgeneric jm_setUserEmailConfigurationInterface_1 (this p1)))
(cl-defmethod jm_setUserEmailConfigurationInterface_1 ((this UserConfigurationInterface) l_userEmailConfigurationInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setUserEmailConfigurationInterface")))

    
(unless (fboundp 'jm_getTimeCreated_0) (cl-defgeneric jm_getTimeCreated_0 (this)))
(cl-defmethod jm_getTimeCreated_0 ((this UserConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTimeCreated")))

    
(unless (fboundp 'jm_getTimeLastModified_0) (cl-defgeneric jm_getTimeLastModified_0 (this)))
(cl-defmethod jm_getTimeLastModified_0 ((this UserConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTimeLastModified")))

    
(unless (fboundp 'jm_setTimeCreated_1) (cl-defgeneric jm_setTimeCreated_1 (this p1)))
(cl-defmethod jm_setTimeCreated_1 ((this UserConfigurationInterface) l_timeCreated)
  (JR.throw (JR.newException "AbstractMethodError" "setTimeCreated")))

    
(unless (fboundp 'jm_setTimeLastModified_1) (cl-defgeneric jm_setTimeLastModified_1 (this p1)))
(cl-defmethod jm_setTimeLastModified_1 ((this UserConfigurationInterface) l_timeLastModified)
  (JR.throw (JR.newException "AbstractMethodError" "setTimeLastModified")))


(JR.classPackage "UserConfigurationInterface" "org.allbinary.business.user.modules.configuration")

