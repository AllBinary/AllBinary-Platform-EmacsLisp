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

(defclass ImmediateCommandFormInputProcessor (CommandFormInputProcessor)
  ((f_timeHelper :initform nil)
   (f_gameCommandCanvas :initform nil)))

    
(defun ImmediateCommandFormInputProcessor.jnew_4 (l_gameKeyEventList l_playerInputId l_gameCommandCanvas l_form)
  (let ((this (make-instance 'ImmediateCommandFormInputProcessor)))
    (ImmediateCommandFormInputProcessor.jinit_4 this l_gameKeyEventList l_playerInputId l_gameCommandCanvas l_form)
    this))

(defun ImmediateCommandFormInputProcessor.jinit_4 (this l_gameKeyEventList l_playerInputId l_gameCommandCanvas l_form)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CommandFormInputProcessor" 4 this l_gameKeyEventList l_playerInputId l_gameCommandCanvas l_form)
    (setf (slot-value this 'f_timeHelper) (TimeDelayHelper.jnew_1 25))
     nil)
        (setf (JR.lexicalField this 'f_gameCommandCanvas) l_gameCommandCanvas)))
  this)

    
(unless (fboundp 'jm_onPressGameKeyEvent_1) (cl-defgeneric jm_onPressGameKeyEvent_1 (this p1)))
(cl-defmethod jm_onPressGameKeyEvent_1 ((this ImmediateCommandFormInputProcessor) l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote CommandFormInputProcessor) (function jm_onPressGameKeyEvent_1) this l_gameKeyEvent)
            (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_timeHelper))
                (progn
                (jm_processInputList_0 this)
                (jm_onChangeRepaint_1 (slot-value (JR.lexicalField this 'f_gameCommandCanvas) 'f_repaintBehavior) (jm_getCanvas_0 this))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_ON_PRESS_GAME_KEY) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_onDownGameKeyEvent_1) (cl-defgeneric jm_onDownGameKeyEvent_1 (this p1)))
(cl-defmethod jm_onDownGameKeyEvent_1 ((this ImmediateCommandFormInputProcessor) l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote CommandFormInputProcessor) (function jm_onDownGameKeyEvent_1) this l_gameKeyEvent)
            (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_timeHelper))
                (progn
                (jm_processInputList_0 this)
                (jm_onChangeRepaint_1 (slot-value (JR.lexicalField this 'f_gameCommandCanvas) 'f_repaintBehavior) (jm_getCanvas_0 this))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_ON_DOWN_GAME_KEY) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_onUpGameKeyEvent_1) (cl-defgeneric jm_onUpGameKeyEvent_1 (this p1)))
(cl-defmethod jm_onUpGameKeyEvent_1 ((this ImmediateCommandFormInputProcessor) l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote CommandFormInputProcessor) (function jm_onUpGameKeyEvent_1) this l_gameKeyEvent)
            (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_timeHelper))
                (progn
                (jm_processInputList_0 this)
                (jm_onChangeRepaint_1 (slot-value (JR.lexicalField this 'f_gameCommandCanvas) 'f_repaintBehavior) (jm_getCanvas_0 this))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_ON_UP_GAME_KEY) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_onMotionGestureEvent_1) (cl-defgeneric jm_onMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onMotionGestureEvent_1 ((this ImmediateCommandFormInputProcessor) l_motionGestureEvent)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote CommandFormInputProcessor) (function jm_onMotionGestureEvent_1) this l_motionGestureEvent)
            (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_timeHelper))
                (progn
                (jm_processInputList_0 this)
                (jm_onChangeRepaint_1 (slot-value (JR.lexicalField this 'f_gameCommandCanvas) 'f_repaintBehavior) (jm_getCanvas_0 this))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "onMotionGestureEvent" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ImmediateCommandFormInputProcessor" "CommandFormInputProcessor")


(JR.classPackage "ImmediateCommandFormInputProcessor" "org.allbinary.game.displayable.canvas")

