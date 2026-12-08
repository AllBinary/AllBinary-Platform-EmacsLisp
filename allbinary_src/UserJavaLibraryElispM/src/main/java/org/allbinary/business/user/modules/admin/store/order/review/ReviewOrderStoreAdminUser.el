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
;;;; package org.allbinary.business.user.modules.admin.store.order.review

(defclass ReviewOrderStoreAdminUser (User)
  ())

    
(defun ReviewOrderStoreAdminUser.jnew_0 ()
  (let ((this (make-instance 'ReviewOrderStoreAdminUser)))
    (ReviewOrderStoreAdminUser.jinit_0 this)
    this))

(defun ReviewOrderStoreAdminUser.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "User" 0 this) nil)))
  this)

    
(defun ReviewOrderStoreAdminUser.jnew_1 (l_userHashMap)
  (let ((this (make-instance 'ReviewOrderStoreAdminUser)))
    (ReviewOrderStoreAdminUser.jinit_1 this l_userHashMap)
    this))

(defun ReviewOrderStoreAdminUser.jinit_1 (this l_userHashMap)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "User" 1 this l_userHashMap) nil)))
  this)

    
(unless (fboundp 'jm_validateSession_1) (cl-defgeneric jm_validateSession_1 (this p1)))
(cl-defmethod jm_validateSession_1 ((this ReviewOrderStoreAdminUser) l_weblisketSession)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote User) (function jm_validateSession_1) this l_weblisketSession)
        (jm_updateSession_1 this l_weblisketSession))))

    
(unless (fboundp 'jm_updateSession_1) (cl-defgeneric jm_updateSession_1 (this p1)))
(cl-defmethod jm_updateSession_1 ((this ReviewOrderStoreAdminUser) l_weblisketSession)
  (let ()
    (cl-block jreturn
        (jm_setStoreName_1 l_weblisketSession (jm_getPermissions_0 this)))))
(JR.inheritStatics "ReviewOrderStoreAdminUser" "User")


(JR.classPackage "ReviewOrderStoreAdminUser" "org.allbinary.business.user.modules.admin.store.order.review")

