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
;;;; package org.allbinary.game.configuration.feature

(defclass TouchFeature (Feature)
  ())

    
(defun TouchFeature.jnew_1 (l_name)
  (let ((this (make-instance 'TouchFeature)))
    (TouchFeature.jinit_1 this l_name)
    this))

(defun TouchFeature.jinit_1 (this l_name)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Feature" 1 this l_name) nil)))
  this)
(JR.inheritStatics "TouchFeature" "Feature")


(JR.classPackage "TouchFeature" "org.allbinary.game.configuration.feature")

