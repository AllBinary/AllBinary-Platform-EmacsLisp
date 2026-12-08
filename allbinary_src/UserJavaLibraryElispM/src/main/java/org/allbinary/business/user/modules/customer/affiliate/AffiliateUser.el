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
;;;; package org.allbinary.business.user.modules.customer.affiliate

(defclass AffiliateUser (User)
  ((f_affiliateSales :initform nil)))

    
(defun AffiliateUser.jnew_0 ()
  (let ((this (make-instance 'AffiliateUser)))
    (AffiliateUser.jinit_0 this)
    this))

(defun AffiliateUser.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "User" 0 this)
     nil)
        (setf (JR.lexicalField this 'f_affiliateSales) (AffiliateSales.jnew_0))))
  this)

    
(defun AffiliateUser.jnew_1 (l_userHashMap)
  (let ((this (make-instance 'AffiliateUser)))
    (AffiliateUser.jinit_1 this l_userHashMap)
    this))

(defun AffiliateUser.jinit_1 (this l_userHashMap)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "User" 1 this l_userHashMap)
     nil)
        (setf (JR.lexicalField this 'f_affiliateSales) (AffiliateSales.jnew_0))))
  this)

    
(unless (fboundp 'jm_validateSession_1) (cl-defgeneric jm_validateSession_1 (this p1)))
(cl-defmethod jm_validateSession_1 ((this AffiliateUser) l_weblisketSession)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote User) (function jm_validateSession_1) this l_weblisketSession)
        (jm_updateSession_1 this l_weblisketSession))))

    
(unless (fboundp 'jm_updateSession_1) (cl-defgeneric jm_updateSession_1 (this p1)))
(cl-defmethod jm_updateSession_1 ((this AffiliateUser) l_weblisketSession)
  (let ()
    (cl-block jreturn
        (jm_setStoreName_1 l_weblisketSession (jm_getPermissions_0 this)))))

    
(unless (fboundp 'jm_isSessionValid_0) (cl-defgeneric jm_isSessionValid_0 (this)))
(cl-defmethod jm_isSessionValid_0 ((this AffiliateUser))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isValid_0 (JR.lexicalField this 'f_affiliateSales))))))
(JR.inheritStatics "AffiliateUser" "User")


(JR.classPackage "AffiliateUser" "org.allbinary.business.user.modules.customer.affiliate")

