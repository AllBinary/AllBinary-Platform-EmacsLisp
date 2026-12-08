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

(defclass BasicDirectionAIHelper (JObject)
  ((f_name :initform nil)
   (f_angleInfo :initform nil)))

    
(defun BasicDirectionAIHelper.jnew_2 (l_name l_angleInfo)
  (let ((this (make-instance 'BasicDirectionAIHelper)))
    (BasicDirectionAIHelper.jinit_2 this l_name l_angleInfo)
    this))

(defun BasicDirectionAIHelper.jinit_2 (this l_name l_angleInfo)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_angleInfo) l_angleInfo)))
  this)

    
(unless (fboundp 'jm_turnAI_1) (cl-defgeneric jm_turnAI_1 (this p1)))
(cl-defmethod jm_turnAI_1 ((this BasicDirectionAIHelper) l_frame)
  (let (l_keyDirection l_directionAngle l_angle l_degrees)
    (cl-block jreturn
        (setf l_keyDirection (JR.i32 (- 1)))
        (setf l_directionAngle (jm_getFrameAngle_1 (jm_getAngleIncrementInfo_0 (JR.lexicalField this 'f_angleInfo)) l_frame))
        (setf l_angle (jm_getAngle_0 (JR.lexicalField this 'f_angleInfo)))
        (setf l_degrees (abs (JR.i32 (- l_directionAngle (JR.i32 l_angle)))))
        (if (< l_degrees 180)
            (progn
            (if (> (JR.i32 l_angle) l_directionAngle)
                (progn
                (setf l_keyDirection (Canvas.jstatic_LEFT)))
                (if (< (JR.i32 l_angle) l_directionAngle)
                (progn
                (setf l_keyDirection (Canvas.jstatic_RIGHT))))))
            (progn
            (if (> (JR.i32 l_angle) l_directionAngle)
                (progn
                (setf l_keyDirection (Canvas.jstatic_RIGHT)))
                (if (< (JR.i32 l_angle) l_directionAngle)
                (progn
                (setf l_keyDirection (Canvas.jstatic_LEFT)))))))
        (cl-return-from jreturn l_keyDirection))))

    
(unless (fboundp 'jm_getAIKeyPressed_1) (cl-defgeneric jm_getAIKeyPressed_1 (this p1)))
(cl-defmethod jm_getAIKeyPressed_1 ((this BasicDirectionAIHelper) l_frame)
  (let (l_angle)
    (cl-block jreturn
        (setf l_angle (JR.i16 (jm_getFrameAngle_1 (jm_getAngleIncrementInfo_0 (JR.lexicalField this 'f_angleInfo)) (jm_intValue_0 l_frame))))
        (if (/= (jm_getAngle_0 (JR.lexicalField this 'f_angleInfo)) l_angle)
            (progn
            (cl-return-from jreturn (jm_turnAI_1 this (jm_intValue_0 l_frame))))
            (progn
            (cl-return-from jreturn (Canvas.jstatic_UP)))))))

    
(unless (fboundp 'jm_getAIKeyPressedFromDirection_1) (cl-defgeneric jm_getAIKeyPressedFromDirection_1 (this p1)))
(cl-defmethod jm_getAIKeyPressedFromDirection_1 ((this BasicDirectionAIHelper) l_geographicMapDirectionData)
  (let (l_keyDirection l_angleIncrementInfo l_directionFactory)
    (cl-block jreturn
        (setf l_keyDirection (JR.i32 (- 1)))
        (setf l_angleIncrementInfo (jm_getAngleIncrementInfo_0 (JR.lexicalField this 'f_angleInfo)))
        (setf l_directionFactory (DirectionFactory.jm_getInstance_0))
        (if (eq l_geographicMapDirectionData (slot-value l_directionFactory 'f_DOWN))
            (progn
            (setf l_keyDirection (jm_getAIKeyPressed_1 this (slot-value l_angleIncrementInfo 'f_DOWN_FRAME))))
            (if (eq l_geographicMapDirectionData (slot-value l_directionFactory 'f_UP))
            (progn
            (setf l_keyDirection (jm_getAIKeyPressed_1 this (slot-value l_angleIncrementInfo 'f_UP_FRAME))))
            (if (eq l_geographicMapDirectionData (slot-value l_directionFactory 'f_LEFT))
            (progn
            (setf l_keyDirection (jm_getAIKeyPressed_1 this (slot-value l_angleIncrementInfo 'f_LEFT_FRAME))))
            (if (eq l_geographicMapDirectionData (slot-value l_directionFactory 'f_RIGHT))
            (progn
            (setf l_keyDirection (jm_getAIKeyPressed_1 this (slot-value l_angleIncrementInfo 'f_RIGHT_FRAME))))))))
        (cl-return-from jreturn l_keyDirection))))

    
(unless (fboundp 'jm_getAngleInfoP_0) (cl-defgeneric jm_getAngleInfoP_0 (this)))
(cl-defmethod jm_getAngleInfoP_0 ((this BasicDirectionAIHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_angleInfo)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this BasicDirectionAIHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))


(JR.classPackage "BasicDirectionAIHelper" "org.allbinary.game.ai.path")

