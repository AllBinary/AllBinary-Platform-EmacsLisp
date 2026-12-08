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

(defclass RaceTrackInfo (JObject)
  ((f_id :initform nil)
   (f_name :initform nil)
   (f_raceTrackFrictionProperties :initform nil)
   (f_foregroundBasicColor :initform nil)
   (f_backgroundBasicColor :initform nil)
   (f_qualifyTime :initform 0)
   (f_worstContinuePosition :initform 0)
   (f_totalLaps :initform 0)))

    
(defun RaceTrackInfo.jnew_8 (l_id l_name l_raceTrackFrictionProperties l_foregroundBasicColor l_backgroundBasicColor l_qualifyTime l_worstContinuePosition l_totalLaps)
  (let ((this (make-instance 'RaceTrackInfo)))
    (RaceTrackInfo.jinit_8 this l_id l_name l_raceTrackFrictionProperties l_foregroundBasicColor l_backgroundBasicColor l_qualifyTime l_worstContinuePosition l_totalLaps)
    this))

(defun RaceTrackInfo.jinit_8 (this l_id l_name l_raceTrackFrictionProperties l_foregroundBasicColor l_backgroundBasicColor l_qualifyTime l_worstContinuePosition l_totalLaps)
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) l_id)
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_raceTrackFrictionProperties) l_raceTrackFrictionProperties)
        (setf (JR.lexicalField this 'f_backgroundBasicColor) l_backgroundBasicColor)
        (setf (JR.lexicalField this 'f_foregroundBasicColor) l_foregroundBasicColor)
        (setf (JR.lexicalField this 'f_qualifyTime) l_qualifyTime)
        (setf (JR.lexicalField this 'f_worstContinuePosition) l_worstContinuePosition)
        (setf (JR.lexicalField this 'f_totalLaps) l_totalLaps)))
  this)

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this RaceTrackInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_id)))))

    
(unless (fboundp 'jm_setId_1) (cl-defgeneric jm_setId_1 (this p1)))
(cl-defmethod jm_setId_1 ((this RaceTrackInfo) l_id)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) l_id))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this RaceTrackInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this RaceTrackInfo) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name))))

    
(unless (fboundp 'jm_getQualifyTime_0) (cl-defgeneric jm_getQualifyTime_0 (this)))
(cl-defmethod jm_getQualifyTime_0 ((this RaceTrackInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_qualifyTime)))))

    
(unless (fboundp 'jm_setQualifyTime_1) (cl-defgeneric jm_setQualifyTime_1 (this p1)))
(cl-defmethod jm_setQualifyTime_1 ((this RaceTrackInfo) l_qualifyTime)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_qualifyTime) l_qualifyTime))))

    
(unless (fboundp 'jm_getWorstContinuePosition_0) (cl-defgeneric jm_getWorstContinuePosition_0 (this)))
(cl-defmethod jm_getWorstContinuePosition_0 ((this RaceTrackInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_worstContinuePosition)))))

    
(unless (fboundp 'jm_setWorstContinuePosition_1) (cl-defgeneric jm_setWorstContinuePosition_1 (this p1)))
(cl-defmethod jm_setWorstContinuePosition_1 ((this RaceTrackInfo) l_worstContinuePosition)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_worstContinuePosition) l_worstContinuePosition))))

    
(unless (fboundp 'jm_getTotalLaps_0) (cl-defgeneric jm_getTotalLaps_0 (this)))
(cl-defmethod jm_getTotalLaps_0 ((this RaceTrackInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_totalLaps)))))

    
(unless (fboundp 'jm_setTotalLaps_1) (cl-defgeneric jm_setTotalLaps_1 (this p1)))
(cl-defmethod jm_setTotalLaps_1 ((this RaceTrackInfo) l_totalLaps)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_totalLaps) l_totalLaps))))

    
(unless (fboundp 'jm_getForegroundBasicColor_0) (cl-defgeneric jm_getForegroundBasicColor_0 (this)))
(cl-defmethod jm_getForegroundBasicColor_0 ((this RaceTrackInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_foregroundBasicColor)))))

    
(unless (fboundp 'jm_setForegroundBasicColor_1) (cl-defgeneric jm_setForegroundBasicColor_1 (this p1)))
(cl-defmethod jm_setForegroundBasicColor_1 ((this RaceTrackInfo) l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_foregroundBasicColor) l_foregroundBasicColor))))

    
(unless (fboundp 'jm_getBackgroundBasicColor_0) (cl-defgeneric jm_getBackgroundBasicColor_0 (this)))
(cl-defmethod jm_getBackgroundBasicColor_0 ((this RaceTrackInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_backgroundBasicColor)))))

    
(unless (fboundp 'jm_setBackgroundBasicColor_1) (cl-defgeneric jm_setBackgroundBasicColor_1 (this p1)))
(cl-defmethod jm_setBackgroundBasicColor_1 ((this RaceTrackInfo) l_backgroundBasicColor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_backgroundBasicColor) l_backgroundBasicColor))))

    
(unless (fboundp 'jm_getRaceTrackFrictionProperties_0) (cl-defgeneric jm_getRaceTrackFrictionProperties_0 (this)))
(cl-defmethod jm_getRaceTrackFrictionProperties_0 ((this RaceTrackInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_raceTrackFrictionProperties)))))

    
(unless (fboundp 'jm_setRaceTrackFrictionProperties_1) (cl-defgeneric jm_setRaceTrackFrictionProperties_1 (this p1)))
(cl-defmethod jm_setRaceTrackFrictionProperties_1 ((this RaceTrackInfo) l_raceTrackFrictionProperties)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_raceTrackFrictionProperties) l_raceTrackFrictionProperties))))


(JR.classPackage "RaceTrackInfo" "org.allbinary.media.graphics.geography.map.racetrack")

