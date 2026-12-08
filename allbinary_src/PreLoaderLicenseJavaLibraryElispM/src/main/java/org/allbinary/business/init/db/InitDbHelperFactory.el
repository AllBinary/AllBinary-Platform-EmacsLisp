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

(defclass InitDbHelperFactory (JObject)
  ())

(defvar InitDbHelperFactory.jcell_CLASSNAME :jnone)
(defun InitDbHelperFactory.jstatic_CLASSNAME ()
  (when (eq InitDbHelperFactory.jcell_CLASSNAME :jnone) (setq InitDbHelperFactory.jcell_CLASSNAME nil) (setq InitDbHelperFactory.jcell_CLASSNAME "org.allbinary.business.installer.InitDbCrypted"))
  InitDbHelperFactory.jcell_CLASSNAME)
(defun InitDbHelperFactory.jset_CLASSNAME (value) (setq InitDbHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter InitDbHelperFactory.jstatic_CLASSNAME InitDbHelperFactory.jset_CLASSNAME)

    
(defun InitDbHelperFactory.jnew_0 ()
  (let ((this (make-instance 'InitDbHelperFactory)))
    (InitDbHelperFactory.jinit_0 this)
    this))

(defun InitDbHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun InitDbHelperFactory.jm_getInstance_2 (l_abeClientInformation l_databaseConnectionInfoInterface)
  (let (l_params l_classes l_anyType)
    (cl-block jreturn
        (setf l_params (JR.newArray nil 1))
        (setf l_classes (JR.newArray nil 1))
        (setf (aref l_classes 0) "DatabaseConnectionInfoInterface")
        (setf (aref l_params 0) l_databaseConnectionInfoInterface)
        (setf l_anyType (jm_getInstance_4 (AbeFactory.jm_getInstance_0) l_abeClientInformation (InitDbHelperFactory.jstatic_CLASSNAME) l_classes l_params))
        (cl-return-from jreturn l_anyType))))

    
(defun InitDbHelperFactory.jm_getInstance_1 (l_abeClientInformation)
  (let (l_anyType)
    (cl-block jreturn
        (setf l_anyType (jm_getInstance_4 (AbeFactory.jm_getInstance_0) l_abeClientInformation (InitDbHelperFactory.jstatic_CLASSNAME) nil nil))
        (cl-return-from jreturn l_anyType))))


(JR.classPackage "InitDbHelperFactory" "org.allbinary.business.init.db")

