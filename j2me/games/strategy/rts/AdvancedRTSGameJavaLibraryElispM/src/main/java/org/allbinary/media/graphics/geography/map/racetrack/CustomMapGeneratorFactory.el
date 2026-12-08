;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(defclass CustomMapGeneratorFactory (CustomMapGeneratorBaseFactory)
  ())

(defun CustomMapGeneratorFactory.jnew_0 ()
  (let ((this (make-instance 'CustomMapGeneratorFactory)))
    (CustomMapGeneratorFactory.jinit_0 this)
    this))

(defun CustomMapGeneratorFactory.jinit_0 (this)
  (JR.superInit "CustomMapGeneratorBaseFactory" 0 this)
  this)

    
(unless (fboundp 'jm_create_1) (cl-defgeneric jm_create_1 (this p1)))
(cl-defmethod jm_create_1 ((this CustomMapGeneratorFactory) l_raceTrackGeographicMap)
  (if (or (and l_raceTrackGeographicMap (with-no-warnings (cl-next-method-p)) (cl-find-class 'RaceTrackGeographicMap) (not (JR.instanceOf l_raceTrackGeographicMap 'RaceTrackGeographicMap)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CustomMapGenerator.jnew_1 l_raceTrackGeographicMap))))))
(JR.inheritStatics "CustomMapGeneratorFactory" "CustomMapGeneratorBaseFactory")


(JR.classPackage "CustomMapGeneratorFactory" "org.allbinary.media.graphics.geography.map.racetrack")

