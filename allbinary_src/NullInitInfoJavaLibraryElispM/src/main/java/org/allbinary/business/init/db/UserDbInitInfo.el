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
;;;; package org.allbinary.business.init.db

(defclass UserDbInitInfo (DbInitInfo)
  ())

    
(defun UserDbInitInfo.jnew_0 ()
  (let ((this (make-instance 'UserDbInitInfo)))
    (UserDbInitInfo.jinit_0 this)
    this))

(defun UserDbInitInfo.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DbInitInfo" 2 this nil nil) nil)))
  this)

    
(defun UserDbInitInfo.jnew_1 (l_read)
  (let ((this (make-instance 'UserDbInitInfo)))
    (UserDbInitInfo.jinit_1 this l_read)
    this))

(defun UserDbInitInfo.jinit_1 (this l_read)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DbInitInfo" 2 this nil nil) nil)))
  this)
(JR.inheritStatics "UserDbInitInfo" "DbInitInfo")


(JR.classPackage "UserDbInitInfo" "org.allbinary.business.init.db")

