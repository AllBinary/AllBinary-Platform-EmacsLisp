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

(defclass UserConfiguration (JObject)
  ((f_userEmailConfigurationInterface :initform nil)
   (f_timeCreated :initform nil)
   (f_timeLastModified :initform nil)))

(JR.registerInterfaces (quote UserConfiguration) (quote (UserConfigurationInterface )))

    
(defun UserConfiguration.jnew_0 ()
  (let ((this (make-instance 'UserConfiguration)))
    (UserConfiguration.jinit_0 this)
    this))

(defun UserConfiguration.jinit_0 (this)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userEmailConfigurationInterface) (UserEmailConfiguration.jnew_0))
        (setf (JR.lexicalField this 'f_timeCreated) (TimeCreated.jnew_1 0))
        (setf (JR.lexicalField this 'f_timeLastModified) (TimeLastModified.jnew_1 0))))
  this)

    
(defun UserConfiguration.jnew_1 (l_hashMap)
  (let ((this (make-instance 'UserConfiguration)))
    (UserConfiguration.jinit_1 this l_hashMap)
    this))

(defun UserConfiguration.jinit_1 (this l_hashMap)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userEmailConfigurationInterface) (UserEmailConfiguration.jnew_1 l_hashMap))
        (setf (JR.lexicalField this 'f_timeCreated) (TimeCreated.jnew_1 (jm_get_1 l_hashMap (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED))))
        (setf (JR.lexicalField this 'f_timeLastModified) (TimeLastModified.jnew_1 (jm_get_1 l_hashMap (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED))))))
  this)

    
(unless (fboundp 'jm_getUserEmailConfigurationInterface_0) (cl-defgeneric jm_getUserEmailConfigurationInterface_0 (this)))
(cl-defmethod jm_getUserEmailConfigurationInterface_0 ((this UserConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userEmailConfigurationInterface)))))

    
(unless (fboundp 'jm_setUserEmailConfigurationInterface_1) (cl-defgeneric jm_setUserEmailConfigurationInterface_1 (this p1)))
(cl-defmethod jm_setUserEmailConfigurationInterface_1 ((this UserConfiguration) l_userEmailConfigurationInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userEmailConfigurationInterface) l_userEmailConfigurationInterface))))

    
(unless (fboundp 'jm_getTimeCreated_0) (cl-defgeneric jm_getTimeCreated_0 (this)))
(cl-defmethod jm_getTimeCreated_0 ((this UserConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timeCreated)))))

    
(unless (fboundp 'jm_getTimeLastModified_0) (cl-defgeneric jm_getTimeLastModified_0 (this)))
(cl-defmethod jm_getTimeLastModified_0 ((this UserConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timeLastModified)))))

    
(unless (fboundp 'jm_setTimeCreated_1) (cl-defgeneric jm_setTimeCreated_1 (this p1)))
(cl-defmethod jm_setTimeCreated_1 ((this UserConfiguration) l_timeCreated)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_timeCreated) l_timeCreated))))

    
(unless (fboundp 'jm_setTimeLastModified_1) (cl-defgeneric jm_setTimeLastModified_1 (this p1)))
(cl-defmethod jm_setTimeLastModified_1 ((this UserConfiguration) l_timeLastModified)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_timeLastModified) l_timeLastModified))))
(JR.inheritStatics "UserConfiguration" "UserConfigurationInterface")


(JR.classPackage "UserConfiguration" "org.allbinary.business.user.modules.configuration")

