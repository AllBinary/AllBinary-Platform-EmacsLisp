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
;;;; package org.allbinary.business.installer

;Warning you must have sql root access
(defclass DynamicInitDb (InitDb)
  ())

    
(defun DynamicInitDb.jnew_1 (l_abeClientInformation)
  (let ((this (make-instance 'DynamicInitDb)))
    (DynamicInitDb.jinit_1 this l_abeClientInformation)
    this))

(defun DynamicInitDb.jinit_1 (this l_abeClientInformation)
  (JR.superInit "InitDb" 0 this)
  (let ()
    (cl-block jreturn
        (jm_setHelper_1 this (InitDbHelperFactory.jm_getInstance_1 l_abeClientInformation))))
  this)

    
(defun DynamicInitDb.jnew_2 (l_abeClientInformation l_databaseConnectionInfoInterface)
  (let ((this (make-instance 'DynamicInitDb)))
    (DynamicInitDb.jinit_2 this l_abeClientInformation l_databaseConnectionInfoInterface)
    this))

(defun DynamicInitDb.jinit_2 (this l_abeClientInformation l_databaseConnectionInfoInterface)
  (JR.superInit "InitDb" 0 this)
  (let ()
    (cl-block jreturn
        (jm_setHelper_1 this (InitDbHelperFactory.jm_getInstance_2 l_abeClientInformation l_databaseConnectionInfoInterface))))
  this)
(JR.inheritStatics "DynamicInitDb" "InitDb")


(JR.classPackage "DynamicInitDb" "org.allbinary.business.installer")

