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
;;;; package org.allbinary.input.motion.button

(defclass BasicNeededTouchButtonsBuilder (BaseTouchInput)
  ((f_logUtil :initform nil)))

(defun BasicNeededTouchButtonsBuilder.jnew_0 ()
  (let ((this (make-instance 'BasicNeededTouchButtonsBuilder)))
    (BasicNeededTouchButtonsBuilder.jinit_0 this)
    this))

(defun BasicNeededTouchButtonsBuilder.jinit_0 (this)
  (JR.superInit "BaseTouchInput" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_getList_0) (cl-defgeneric jm_getList_0 (this)))
(cl-defmethod jm_getList_0 ((this BasicNeededTouchButtonsBuilder))
  (let (l_list l_touchButtonLocationHelper l_basicTouchButtonCellPositionFactory l_commonButtons l_animationInterface l_UP l_DOWN l_LEFT l_RIGHT)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (setf l_list (BasicArrayListD.jnew_0))
            (setf l_touchButtonLocationHelper (TouchButtonLocationHelper.jnew_0))
            (setf l_basicTouchButtonCellPositionFactory (BasicTouchButtonCellPositionFactory.jnew_0))
            (setf l_commonButtons (CommonButtons.jm_getInstance_0))
            (setf l_animationInterface (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))
            (setf l_UP (TouchButton.jnew_7 (slot-value (BasicTouchInputFactory.jm_getInstance_0) 'f_UP) l_animationInterface l_animationInterface (slot-value l_commonButtons 'f_NORMAL_BUTTON) (slot-value l_basicTouchButtonCellPositionFactory 'f_SECOND_FROM_BOTTOM_LEFT) (jm_getColumnsRemainderHalf_0 l_touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 l_touchButtonLocationHelper)))
            (setf l_DOWN (TouchButton.jnew_7 (slot-value (BasicTouchInputFactory.jm_getInstance_0) 'f_DOWN) l_animationInterface l_animationInterface (slot-value l_commonButtons 'f_NORMAL_BUTTON) (slot-value l_basicTouchButtonCellPositionFactory 'f_BOTTOM_LEFT) (jm_getColumnsRemainderHalf_0 l_touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 l_touchButtonLocationHelper)))
            (setf l_LEFT (TouchButton.jnew_7 (slot-value (BasicTouchInputFactory.jm_getInstance_0) 'f_LEFT) l_animationInterface l_animationInterface (slot-value l_commonButtons 'f_NORMAL_BUTTON) (slot-value l_basicTouchButtonCellPositionFactory 'f_BOTTOM_SECOND_FROM_RIGHT) (jm_getColumnsRemainderHalf_0 l_touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 l_touchButtonLocationHelper)))
            (setf l_RIGHT (TouchButton.jnew_7 (slot-value (BasicTouchInputFactory.jm_getInstance_0) 'f_RIGHT) l_animationInterface l_animationInterface (slot-value l_commonButtons 'f_NORMAL_BUTTON) (slot-value l_basicTouchButtonCellPositionFactory 'f_BOTTOM_RIGHT) (jm_getColumnsRemainderHalf_0 l_touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 l_touchButtonLocationHelper)))
            (jm_add_1 l_list l_UP)
            (jm_add_1 l_list l_DOWN)
            (jm_add_1 l_list l_LEFT)
            (jm_add_1 l_list l_RIGHT)
            (cl-return-from jreturn l_list)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_LIST) l_e)
            (cl-return-from jreturn (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0))))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "BasicNeededTouchButtonsBuilder" "BaseTouchInput")


(JR.classPackage "BasicNeededTouchButtonsBuilder" "org.allbinary.input.motion.button")

