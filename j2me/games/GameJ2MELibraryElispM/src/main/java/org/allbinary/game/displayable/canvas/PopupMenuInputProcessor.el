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
;;;; package org.allbinary.game.displayable.canvas

(defclass PopupMenuInputProcessor (BasicMenuInputProcessor)
  ((f_rectangleCollisionUtil :initform nil)
   (f_CLICK_DELAY :initform 0)
   (f_clickTimeHelper :initform nil)
   (f_rectangle :initform nil)))

    
(defun PopupMenuInputProcessor.jnew_4 (l_gameKeyEventList l_playerInputId l_gameCanvas l_rectangle)
  (let ((this (make-instance 'PopupMenuInputProcessor)))
    (PopupMenuInputProcessor.jinit_4 this l_gameKeyEventList l_playerInputId l_gameCanvas l_rectangle)
    this))

(defun PopupMenuInputProcessor.jinit_4 (this l_gameKeyEventList l_playerInputId l_gameCanvas l_rectangle)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicMenuInputProcessor" 3 this l_gameKeyEventList l_playerInputId l_gameCanvas)
    (setf (slot-value this 'f_rectangleCollisionUtil) (RectangleCollisionUtil.jm_getInstance_0))
    (setf (slot-value this 'f_CLICK_DELAY) 120)
    (setf (slot-value this 'f_clickTimeHelper) (TimeDelayHelper.jnew_1 (JR.lexicalField this 'f_CLICK_DELAY)))
     nil)
        (setf (JR.lexicalField this 'f_rectangle) l_rectangle)))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this PopupMenuInputProcessor) l_rectangle)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rectangle) l_rectangle))))

    
(unless (fboundp 'jm_processInput_1) (cl-defgeneric jm_processInput_1 (this p1)))
(cl-defmethod jm_processInput_1 ((this PopupMenuInputProcessor) l_key)
  (let (l_gameCanvas)
    (cl-block jreturn
        (if (= l_key (Canvas.jstatic_KEY_STAR))
            (progn
            (setf l_gameCanvas (jm_getCanvas_0 this))
            (jm_toggleMenu_0 l_gameCanvas)
            (cl-return-from jreturn 1)))
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_processInputList_0) (cl-defgeneric jm_processInputList_0 (this)))
(cl-defmethod jm_processInputList_0 ((this PopupMenuInputProcessor))
  (let (l_motionInputsIndex l_list l_size l_key l_gameKeyEvent l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_motionInputsIndex (jm_processMotionInputs_0 this))
            (setf l_list (jm_getGameKeyEventList_0 this))
            (setf l_size (jm_size_0 l_list))
            (setf l_key 0)
            (setf l_gameKeyEvent nil)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_gameKeyEvent (aref (slot-value l_list 'f_objectArray) l_index))
                (if (not (null l_gameKeyEvent))
                    (progn
                    (setf l_key (jm_getKey_0 l_gameKeyEvent))
                    (if (= (jm_processInput_1 this l_key) 1)
                        (progn
                        (cl-return-from jbreak))))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_clear_0 this)
            (if (or (> l_size 0) (>= l_motionInputsIndex 0))
                (progn
                (cl-return-from jreturn 1))
                (progn
                (cl-return-from jreturn (JR.i32 (- 1)))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (GameInputStrings.jm_getInstance_0) 'f_PROCESS_INPUT) l_e)
            (cl-return-from jreturn (JR.i32 (- 1))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_processMotionInputs_0) (cl-defgeneric jm_processMotionInputs_0 (this)))
(cl-defmethod jm_processMotionInputs_0 ((this PopupMenuInputProcessor))
  (let (l_lastIndex l_motionGestureEvent)
    (cl-block jreturn
        (setf l_lastIndex (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_motionGestureEventList)) 1)))
        (if (>= l_lastIndex 0)
            (progn
            (setf l_motionGestureEvent (aref (slot-value (JR.lexicalField this 'f_motionGestureEventList) 'f_objectArray) l_lastIndex))
            (jm_processMotionInput_1 this l_motionGestureEvent)))
        (jm_clear_0 (JR.lexicalField this 'f_motionGestureEventList))
        (cl-return-from jreturn l_lastIndex))))

    
(unless (fboundp 'jm_processMotionInput_1) (cl-defgeneric jm_processMotionInput_1 (this p1)))
(cl-defmethod jm_processMotionInput_1 ((this PopupMenuInputProcessor) l_motionGestureEvent)
  (let (l_touchMotionGestureFactory l_motionGestureInput l_point l_rectPoint l_gameCanvas)
    (cl-block jreturn
        (if (null l_motionGestureEvent)
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Exception: Bug" this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_PROCESS_MOTION_INPUT))
            (cl-return-from jreturn)))
        (setf l_touchMotionGestureFactory (TouchMotionGestureFactory.jm_getInstance_0))
        (setf l_motionGestureInput (jm_getMotionGesture_0 l_motionGestureEvent))
        (if (eq l_motionGestureInput (slot-value l_touchMotionGestureFactory 'f_RELEASED))
            (progn
            (setf l_point (jm_getCurrentPoint_0 l_motionGestureEvent))
            (setf l_rectPoint (jm_getPoint_0 (JR.lexicalField this 'f_rectangle)))
            (if (jm_isInside_6 (JR.lexicalField this 'f_rectangleCollisionUtil) (jm_getX_0 l_rectPoint) (jm_getY_0 l_rectPoint) (JR.i32 (+ (jm_getMaxX_0 (JR.lexicalField this 'f_rectangle)) 20)) (jm_getMaxY_0 (JR.lexicalField this 'f_rectangle)) (jm_getX_0 l_point) (jm_getY_0 l_point))
                (progn
                (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_clickTimeHelper))
                    (progn
                    (setf l_gameCanvas (jm_getCanvas_0 this))
                    (jm_toggleMenu_0 l_gameCanvas))))))))))
(JR.inheritStatics "PopupMenuInputProcessor" "BasicMenuInputProcessor")


(JR.classPackage "PopupMenuInputProcessor" "org.allbinary.game.displayable.canvas")

