;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2007 AllBinary 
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

(defclass BuildingScrollTouchButtonsBuilder (BaseTouchInput)
  ((f_logUtil :initform nil)))

(defun BuildingScrollTouchButtonsBuilder.jnew_0 ()
  (let ((this (make-instance 'BuildingScrollTouchButtonsBuilder)))
    (BuildingScrollTouchButtonsBuilder.jinit_0 this)
    this))

(defun BuildingScrollTouchButtonsBuilder.jinit_0 (this)
  (JR.superInit "BaseTouchInput" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_getList_0) (cl-defgeneric jm_getList_0 (this)))
(cl-defmethod jm_getList_0 ((this BuildingScrollTouchButtonsBuilder))
  (let (l_list l_touchButtonLocationHelper l_commonButtons l_basicTouchButtonCellPositionFactory l_LEFT l_RIGHT)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (setf l_list (BasicArrayListD.jnew_0))
            (setf l_touchButtonLocationHelper (TouchButtonLocationHelper.jnew_0))
            (setf l_commonButtons (CommonButtons.jm_getInstance_0))
            (setf l_basicTouchButtonCellPositionFactory (BasicTouchButtonCellPositionFactory.jnew_0))
            (setf l_LEFT (TouchButton.jm_createButton_6 (slot-value (BasicTouchInputFactory.jm_getInstance_0) 'f_LEFT) (TouchButtonStrafeLeftResource.jm_getInstance_0) (slot-value l_commonButtons 'f_NORMAL_BUTTON) (slot-value l_basicTouchButtonCellPositionFactory 'f_TOP_LEFT) (jm_getColumnsRemainderHalf_0 l_touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 l_touchButtonLocationHelper)))
            (setf l_RIGHT (TouchButton.jm_createButton_6 (slot-value (BasicTouchInputFactory.jm_getInstance_0) 'f_RIGHT) (TouchButtonStrafeRightResource.jm_getInstance_0) (slot-value l_commonButtons 'f_NORMAL_BUTTON) (slot-value l_basicTouchButtonCellPositionFactory 'f_TOP_RIGHT) (jm_getColumnsRemainderHalf_0 l_touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 l_touchButtonLocationHelper)))
            (jm_add_1 l_list l_LEFT)
            (jm_add_1 l_list l_RIGHT)
            (cl-return-from jreturn l_list)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e)
            (cl-return-from jreturn (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0))))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "BuildingScrollTouchButtonsBuilder" "BaseTouchInput")


(JR.classPackage "BuildingScrollTouchButtonsBuilder" "org.allbinary.input.motion.button")

