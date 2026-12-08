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

(defclass TouchButtonsListBuilder (BaseTouchInput)
  ((f_baseTouchInputList :initform nil)))

(defun TouchButtonsListBuilder.jnew_0 ()
  (let ((this (make-instance 'TouchButtonsListBuilder)))
    (TouchButtonsListBuilder.jinit_0 this)
    this))

(defun TouchButtonsListBuilder.jinit_0 (this)
  (JR.superInit "BaseTouchInput" 0 this)
    (setf (slot-value this 'f_baseTouchInputList) (BasicArrayListD.jnew_0))
  this)

    
(unless (fboundp 'jm_addList_1) (cl-defgeneric jm_addList_1 (this p1)))
(cl-defmethod jm_addList_1 ((this TouchButtonsListBuilder) l_list)
  (let (l_size l_baseTouchInput l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_baseTouchInputList)))
        (setf l_baseTouchInput nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_baseTouchInput (jm_get_1 (JR.lexicalField this 'f_baseTouchInputList) l_index))
            (jm_addAllList_1 l_list (jm_getList_0 l_baseTouchInput)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this TouchButtonsListBuilder) l_baseTouchInput)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_baseTouchInputList) l_baseTouchInput))))
(JR.inheritStatics "TouchButtonsListBuilder" "BaseTouchInput")


(JR.classPackage "TouchButtonsListBuilder" "org.allbinary.input.motion.button")

