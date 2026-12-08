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
;;;; package org.allbinary.input.motion.gesture.configuration

(defclass MotionGestureConfiguration (JObject)
  ((f_diagonalMotionGestureAllowed :initform nil)
   (f_diagonalTolerance :initform 0)
   (f_minimumMotionGesture :initform 0)
   (f_button :initform nil)
   (f_color :initform nil)
   (f_executingActions :initform nil)
   (f_mouseButtonMask :initform 0)
   (f_activeCommands :initform nil)))

    
(defun MotionGestureConfiguration.jnew_0 ()
  (let ((this (make-instance 'MotionGestureConfiguration)))
    (MotionGestureConfiguration.jinit_0 this)
    this))

(defun MotionGestureConfiguration.jinit_0 (this)
    (setf (slot-value this 'f_diagonalMotionGestureAllowed) t)
    (setf (slot-value this 'f_diagonalTolerance) 7)
    (setf (slot-value this 'f_minimumMotionGesture) 9)
    (setf (slot-value this 'f_button) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_color) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLUE))
    (setf (slot-value this 'f_executingActions) t)
    (setf (slot-value this 'f_mouseButtonMask) 0)
    (setf (slot-value this 'f_activeCommands) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_addMotionGestureAction_2) (cl-defgeneric jm_addMotionGestureAction_2 (this p1 p2)))
(cl-defmethod jm_addMotionGestureAction_2 ((this MotionGestureConfiguration) l_list l_commandAction)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_activeCommands) (MotionGestureToMotionGestureActionAssociation.jnew_2 l_list l_commandAction)))))

    
(unless (fboundp 'jm_clearMotionGestureAction_0) (cl-defgeneric jm_clearMotionGestureAction_0 (this)))
(cl-defmethod jm_clearMotionGestureAction_0 ((this MotionGestureConfiguration))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_activeCommands)))))

    
(unless (fboundp 'jm_getAssociateCommandActionsList_0) (cl-defgeneric jm_getAssociateCommandActionsList_0 (this)))
(cl-defmethod jm_getAssociateCommandActionsList_0 ((this MotionGestureConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_activeCommands)))))

    
(unless (fboundp 'jm_isDiagonalMotionGestureAllowed_0) (cl-defgeneric jm_isDiagonalMotionGestureAllowed_0 (this)))
(cl-defmethod jm_isDiagonalMotionGestureAllowed_0 ((this MotionGestureConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_diagonalMotionGestureAllowed)))))

    
(unless (fboundp 'jm_isExecutingActionsAllowed_0) (cl-defgeneric jm_isExecutingActionsAllowed_0 (this)))
(cl-defmethod jm_isExecutingActionsAllowed_0 ((this MotionGestureConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_executingActions)))))

    
(unless (fboundp 'jm_setExecutingActionsAllowed_1) (cl-defgeneric jm_setExecutingActionsAllowed_1 (this p1)))
(cl-defmethod jm_setExecutingActionsAllowed_1 ((this MotionGestureConfiguration) l_executingActionAllowed)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_executingActions) l_executingActionAllowed))))

    
(unless (fboundp 'jm_setDiagonalMotionGestureAllowed_1) (cl-defgeneric jm_setDiagonalMotionGestureAllowed_1 (this p1)))
(cl-defmethod jm_setDiagonalMotionGestureAllowed_1 ((this MotionGestureConfiguration) l_diagonalMotionGestureAllowed)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_diagonalMotionGestureAllowed) l_diagonalMotionGestureAllowed))))

    
(unless (fboundp 'jm_getDiagonalTolerance_0) (cl-defgeneric jm_getDiagonalTolerance_0 (this)))
(cl-defmethod jm_getDiagonalTolerance_0 ((this MotionGestureConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_diagonalTolerance)))))

    
(unless (fboundp 'jm_setDiagonalTolerance_1) (cl-defgeneric jm_setDiagonalTolerance_1 (this p1)))
(cl-defmethod jm_setDiagonalTolerance_1 ((this MotionGestureConfiguration) l_diagonalTolerance)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_diagonalTolerance) l_diagonalTolerance))))

    
(unless (fboundp 'jm_getMinimumMotionGesture_0) (cl-defgeneric jm_getMinimumMotionGesture_0 (this)))
(cl-defmethod jm_getMinimumMotionGesture_0 ((this MotionGestureConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_minimumMotionGesture)))))

    
(unless (fboundp 'jm_setMinimumMotionGesture_1) (cl-defgeneric jm_setMinimumMotionGesture_1 (this p1)))
(cl-defmethod jm_setMinimumMotionGesture_1 ((this MotionGestureConfiguration) l_minimumMotionGesture)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_minimumMotionGesture) l_minimumMotionGesture))))

    
(unless (fboundp 'jm_getButton_0) (cl-defgeneric jm_getButton_0 (this)))
(cl-defmethod jm_getButton_0 ((this MotionGestureConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_button)))))

    
(unless (fboundp 'jm_setButton_1) (cl-defgeneric jm_setButton_1 (this p1)))
(cl-defmethod jm_setButton_1 ((this MotionGestureConfiguration) l_button)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_button) l_button))))

    
(unless (fboundp 'jm_getColor_0) (cl-defgeneric jm_getColor_0 (this)))
(cl-defmethod jm_getColor_0 ((this MotionGestureConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_color)))))

    
(unless (fboundp 'jm_setColor_1) (cl-defgeneric jm_setColor_1 (this p1)))
(cl-defmethod jm_setColor_1 ((this MotionGestureConfiguration) l_color)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_color) l_color))))

    
(unless (fboundp 'jm_getMouseButtonMask_0) (cl-defgeneric jm_getMouseButtonMask_0 (this)))
(cl-defmethod jm_getMouseButtonMask_0 ((this MotionGestureConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_mouseButtonMask)))))

    
(unless (fboundp 'jm_setMouseButtonMask_1) (cl-defgeneric jm_setMouseButtonMask_1 (this p1)))
(cl-defmethod jm_setMouseButtonMask_1 ((this MotionGestureConfiguration) l_mouseButtonMask)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_mouseButtonMask) l_mouseButtonMask))))


(JR.classPackage "MotionGestureConfiguration" "org.allbinary.input.motion.gesture.configuration")

