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
;;;; package org.allbinary.game.midlet

(defclass SpecialDemoGameMidlet (DemoGameMidlet)
  ())

    
(defun SpecialDemoGameMidlet.jnew_4 (l_clientInformationFactory l_licenseLoadingType l_demoSetupFactory l_licenseCheckRunnableFactory)
  (let ((this (make-instance 'SpecialDemoGameMidlet)))
    (SpecialDemoGameMidlet.jinit_4 this l_clientInformationFactory l_licenseLoadingType l_demoSetupFactory l_licenseCheckRunnableFactory)
    this))

(defun SpecialDemoGameMidlet.jinit_4 (this l_clientInformationFactory l_licenseLoadingType l_demoSetupFactory l_licenseCheckRunnableFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DemoGameMidlet" 1 this l_clientInformationFactory) nil)))
  this)

    
(unless (fboundp 'jm_initView_0) (cl-defgeneric jm_initView_0 (this)))
(cl-defmethod jm_initView_0 ((this SpecialDemoGameMidlet))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_preInit_0) (cl-defgeneric jm_preInit_0 (this)))
(cl-defmethod jm_preInit_0 ((this SpecialDemoGameMidlet))
  (let ()
    (cl-block jreturn
        (jm_init_0 (LicenseServerInitFileUtil.jnew_0)))))
(JR.inheritStatics "SpecialDemoGameMidlet" "DemoGameMidlet")


(JR.classPackage "SpecialDemoGameMidlet" "org.allbinary.game.midlet")

