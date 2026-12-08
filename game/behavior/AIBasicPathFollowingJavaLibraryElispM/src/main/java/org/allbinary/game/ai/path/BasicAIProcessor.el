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
;;;; package org.allbinary.game.ai.path

(defclass BasicAIProcessor (JObject)
  ((f_name :initform nil)
   (f_geographicMapCellHistory :initform nil)
   (f_geographicMapCellPositionBasicArrayList :initform nil)
   (f_geographicMapCellPathHistoryInfo :initform nil)
   (f_basicAI :initform nil)
   (f_geographicMapDirectionUtil :initform nil)))

    
(defun BasicAIProcessor.jnew_6 (l_name l_geographicMapCellHistory l_geographicMapCellPathHistoryInfo l_chosenPathList l_angleInfo l_seed)
  (let ((this (make-instance 'BasicAIProcessor)))
    (BasicAIProcessor.jinit_6 this l_name l_geographicMapCellHistory l_geographicMapCellPathHistoryInfo l_chosenPathList l_angleInfo l_seed)
    this))

(defun BasicAIProcessor.jinit_6 (this l_name l_geographicMapCellHistory l_geographicMapCellPathHistoryInfo l_chosenPathList l_angleInfo l_seed)
    
    
    
    
    
    (setf (slot-value this 'f_geographicMapDirectionUtil) (GeographicMapDirectionUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_geographicMapCellHistory) l_geographicMapCellHistory)
        (setf (JR.lexicalField this 'f_geographicMapCellPositionBasicArrayList) l_chosenPathList)
        (setf (JR.lexicalField this 'f_geographicMapCellPathHistoryInfo) l_geographicMapCellPathHistoryInfo)
        (jm_setName_1 this l_name)
        (jm_setNewPath_2 this l_geographicMapCellHistory l_chosenPathList)
        (setf (JR.lexicalField this 'f_basicAI) (BasicDirectionAIHelper.jnew_2 (jm_getName_0 this) l_angleInfo))))
  this)

    
(unless (fboundp 'jm_setNewPath_2) (cl-defgeneric jm_setNewPath_2 (this p1 p2)))
(cl-defmethod jm_setNewPath_2 ((this BasicAIProcessor) l_geographicMapCellHistory l_chosenPathList)
  (let ()
    (cl-block jreturn
        (jm_setGeographicMapCellHistory_1 this l_geographicMapCellHistory)
        (setf (JR.lexicalField this 'f_geographicMapCellPositionBasicArrayList) l_chosenPathList)
        (jm_init_0 this))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this BasicAIProcessor))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_geographicMapCellPathHistoryInfo) (GeographicMapCellPathHistoryInfo.jnew_0))
        (jm_setPreviousOnPathGeographicMapCellPosition_1 (JR.lexicalField this 'f_geographicMapCellPathHistoryInfo) (jm_get_1 (JR.lexicalField this 'f_geographicMapCellPositionBasicArrayList) (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_geographicMapCellPositionBasicArrayList)) 1))))
        (jm_setNextOnPathGeographicMapCellPosition_1 (JR.lexicalField this 'f_geographicMapCellPathHistoryInfo) (jm_get_1 (JR.lexicalField this 'f_geographicMapCellPositionBasicArrayList) (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_geographicMapCellPositionBasicArrayList)) 1))))
        (jm_update_0 this))))

    
(unless (fboundp 'jm_goTowardNextChosenOnPathPosition_1) (cl-defgeneric jm_goTowardNextChosenOnPathPosition_1 (this p1)))
(cl-defmethod jm_goTowardNextChosenOnPathPosition_1 ((this BasicAIProcessor) l_currentGeographicMapCellPosition)
  (let (l_keyDirection l_goToGeographicMapCellPosition l_geographicMapDirectionData)
    (cl-block jreturn
        (setf l_keyDirection (JR.i32 (- 1)))
        (setf l_goToGeographicMapCellPosition (jm_getNextChosenOnPathGeographicMapCellPosition_0 (JR.lexicalField this 'f_geographicMapCellPathHistoryInfo)))
        (setf l_geographicMapDirectionData (jm_getDirectionFromCellPositionToAdjacentCellPosition_2 (JR.lexicalField this 'f_geographicMapDirectionUtil) l_currentGeographicMapCellPosition l_goToGeographicMapCellPosition))
        (if (eq l_geographicMapDirectionData (slot-value (DirectionFactory.jm_getInstance_0) 'f_NOT_BORDERED_WITH))
            (progn
            (setf l_geographicMapDirectionData (jm_getDirectionFromCellPositionToCellPosition_2 (JR.lexicalField this 'f_geographicMapDirectionUtil) l_currentGeographicMapCellPosition l_goToGeographicMapCellPosition))))
        (setf l_keyDirection (jm_getAIKeyPressedFromDirection_1 (JR.lexicalField this 'f_basicAI) l_geographicMapDirectionData))
        (cl-return-from jreturn l_keyDirection))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this BasicAIProcessor))
  (let ()
    (cl-block jreturn
        (jm_setNextUnvisitedOnPathGeographicMapCellPosition_1 (JR.lexicalField this 'f_geographicMapCellPathHistoryInfo) (jm_getFirstUnvisited_0 (jm_getGeographicMapCellHistory_0 this)))
        (jm_setNextChosenOnPathGeographicMapCellPosition_1 (JR.lexicalField this 'f_geographicMapCellPathHistoryInfo) (jm_getNextUnvisitedOnPathGeographicMapCellPosition_0 (JR.lexicalField this 'f_geographicMapCellPathHistoryInfo))))))

    
(unless (fboundp 'jm_processAI_2) (cl-defgeneric jm_processAI_2 (this p1 p2)))
(cl-defmethod jm_processAI_2 ((this BasicAIProcessor) l_myManager l_currentGeographicMapCellPosition)
  (let (l_keyDirection)
    (cl-block jreturn
        (setf l_keyDirection (JR.i32 (- 1)))
        (if (jm_contains_1 (JR.lexicalField this 'f_geographicMapCellPositionBasicArrayList) l_currentGeographicMapCellPosition)
            (progn
            (jm_update_0 this)
            (setf l_keyDirection (jm_goTowardNextChosenOnPathPosition_1 this l_currentGeographicMapCellPosition))
            (jm_setPreviousOnPathGeographicMapCellPosition_1 (JR.lexicalField this 'f_geographicMapCellPathHistoryInfo) l_currentGeographicMapCellPosition))
            (progn
            (setf l_keyDirection (jm_goTowardNextChosenOnPathPosition_1 this l_currentGeographicMapCellPosition))))
        (cl-return-from jreturn l_keyDirection))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this BasicAIProcessor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this BasicAIProcessor) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name))))

    
(unless (fboundp 'jm_getGeographicMapCellPathHistoryInfo_0) (cl-defgeneric jm_getGeographicMapCellPathHistoryInfo_0 (this)))
(cl-defmethod jm_getGeographicMapCellPathHistoryInfo_0 ((this BasicAIProcessor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_geographicMapCellPathHistoryInfo)))))

    
(unless (fboundp 'jm_setGeographicMapCellPathHistoryInfo_1) (cl-defgeneric jm_setGeographicMapCellPathHistoryInfo_1 (this p1)))
(cl-defmethod jm_setGeographicMapCellPathHistoryInfo_1 ((this BasicAIProcessor) l_geographicMapCellPathHistoryInfo)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_geographicMapCellPathHistoryInfo) l_geographicMapCellPathHistoryInfo))))

    
(unless (fboundp 'jm_getGeographicMapCellHistory_0) (cl-defgeneric jm_getGeographicMapCellHistory_0 (this)))
(cl-defmethod jm_getGeographicMapCellHistory_0 ((this BasicAIProcessor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_geographicMapCellHistory)))))

    
(unless (fboundp 'jm_setGeographicMapCellHistory_1) (cl-defgeneric jm_setGeographicMapCellHistory_1 (this p1)))
(cl-defmethod jm_setGeographicMapCellHistory_1 ((this BasicAIProcessor) l_geographicMapCellHistory)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_geographicMapCellHistory) l_geographicMapCellHistory))))


(JR.classPackage "BasicAIProcessor" "org.allbinary.game.ai.path")

