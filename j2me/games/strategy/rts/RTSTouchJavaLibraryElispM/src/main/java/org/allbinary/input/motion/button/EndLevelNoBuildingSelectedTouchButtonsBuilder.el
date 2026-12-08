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

(defclass EndLevelNoBuildingSelectedTouchButtonsBuilder (TouchButtonsListBuilder)
  ((f_logUtil :initform nil)))

(defun EndLevelNoBuildingSelectedTouchButtonsBuilder.jnew_0 ()
  (let ((this (make-instance 'EndLevelNoBuildingSelectedTouchButtonsBuilder)))
    (EndLevelNoBuildingSelectedTouchButtonsBuilder.jinit_0 this)
    this))

(defun EndLevelNoBuildingSelectedTouchButtonsBuilder.jinit_0 (this)
  (JR.superInit "TouchButtonsListBuilder" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_getList_0) (cl-defgeneric jm_getList_0 (this)))
(cl-defmethod jm_getList_0 ((this EndLevelNoBuildingSelectedTouchButtonsBuilder))
  (let (l_list)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (setf l_list (BasicArrayListD.jnew_0))
            (jm_addAllList_1 l_list (jm_getList_0 (BasicTouchButtonsBuilder.jnew_0)))
            (jm_addAllList_1 l_list (jm_getList_0 (BuildingScrollTouchButtonsBuilder.jnew_0)))
            (jm_addList_1 this l_list)
            (cl-return-from jreturn l_list)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e)
            (cl-return-from jreturn (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0))))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "EndLevelNoBuildingSelectedTouchButtonsBuilder" "TouchButtonsListBuilder")


(JR.classPackage "EndLevelNoBuildingSelectedTouchButtonsBuilder" "org.allbinary.input.motion.button")

