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
;;;; package org.allbinary.game.media.graphics.geography.map.racetrack

(defclass DynamicRaceTracksPathPrinter (RaceTracksPathPrinter)
  ((f_logUtil :initform nil)))

(defun DynamicRaceTracksPathPrinter.jnew_0 ()
  (let ((this (make-instance 'DynamicRaceTracksPathPrinter)))
    (DynamicRaceTracksPathPrinter.jinit_0 this)
    this))

(defun DynamicRaceTracksPathPrinter.jinit_0 (this)
  (JR.superInit "RaceTracksPathPrinter" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_printAllPaths_3) (cl-defgeneric jm_printAllPaths_3 (this p1 p2 p3)))
(cl-defmethod jm_printAllPaths_3 ((this DynamicRaceTracksPathPrinter) l_raceTrackGeographicMapInterfaceFactoryInterface l_pathFindingInfo l_size)
  (let (l_geographicMapInterface l_list l_index l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_geographicMapInterface (jm_getTrackInstance_1 l_raceTrackGeographicMapInterfaceFactoryInterface (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) l_index)))
                (setf l_list (jm_createList_4 (PathGenerator.jm_getInstance_0) l_geographicMapInterface (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0) l_pathFindingInfo 10))
                (JR.println (JR.concat "Track " (JR.str l_index)))
                (jm_printPaths_1 this l_list))
                    (setf l_index (JR.i32 (+ l_index 1))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_PROCESS) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "DynamicRaceTracksPathPrinter" "RaceTracksPathPrinter")


(JR.classPackage "DynamicRaceTracksPathPrinter" "org.allbinary.game.media.graphics.geography.map.racetrack")

