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

(defclass RaceTrackFrictionProperties (JObject)
  ((f_ROAD_FRICTION_NOMINATOR :initform 0)
   (f_GROUND_FRICTION_NOMINATOR :initform 0)))

    
(defun RaceTrackFrictionProperties.jnew_2 (l_roadFriction l_groundFriction)
  (let ((this (make-instance 'RaceTrackFrictionProperties)))
    (RaceTrackFrictionProperties.jinit_2 this l_roadFriction l_groundFriction)
    this))

(defun RaceTrackFrictionProperties.jinit_2 (this l_roadFriction l_groundFriction)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ROAD_FRICTION_NOMINATOR) (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) l_roadFriction)))
        (setf (JR.lexicalField this 'f_GROUND_FRICTION_NOMINATOR) (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) l_groundFriction)))))
  this)

    
(unless (fboundp 'jm_getRoadFrictionNominator_0) (cl-defgeneric jm_getRoadFrictionNominator_0 (this)))
(cl-defmethod jm_getRoadFrictionNominator_0 ((this RaceTrackFrictionProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ROAD_FRICTION_NOMINATOR)))))

    
(unless (fboundp 'jm_getGroundFrictionNominator_0) (cl-defgeneric jm_getGroundFrictionNominator_0 (this)))
(cl-defmethod jm_getGroundFrictionNominator_0 ((this RaceTrackFrictionProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_GROUND_FRICTION_NOMINATOR)))))


(JR.classPackage "RaceTrackFrictionProperties" "org.allbinary.media.graphics.geography.map.racetrack")

