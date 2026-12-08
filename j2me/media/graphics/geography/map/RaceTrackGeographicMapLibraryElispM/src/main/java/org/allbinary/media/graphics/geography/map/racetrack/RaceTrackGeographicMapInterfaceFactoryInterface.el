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
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(defclass RaceTrackGeographicMapInterfaceFactoryInterface (JObject)
  ())

(defun RaceTrackGeographicMapInterfaceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'RaceTrackGeographicMapInterfaceFactoryInterface)))
    (RaceTrackGeographicMapInterfaceFactoryInterface.jinit_0 this)
    this))

(defun RaceTrackGeographicMapInterfaceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getLevelInstance_1) (cl-defgeneric jm_getLevelInstance_1 (this p1)))
(cl-defmethod jm_getLevelInstance_1 ((this RaceTrackGeographicMapInterfaceFactoryInterface) l_id)
  (JR.throw (JR.newException "AbstractMethodError" "getLevelInstance")))

    
(unless (fboundp 'jm_getTrackInstance_1) (cl-defgeneric jm_getTrackInstance_1 (this p1)))
(cl-defmethod jm_getTrackInstance_1 ((this RaceTrackGeographicMapInterfaceFactoryInterface) l_id)
  (JR.throw (JR.newException "AbstractMethodError" "getTrackInstance")))


(JR.classPackage "RaceTrackGeographicMapInterfaceFactoryInterface" "org.allbinary.media.graphics.geography.map.racetrack")

