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
;;;; package org.allbinary.graphics.form.item

(defclass LimitCommandsVisitor (Visitor)
  ((f_isNotSmallDisplay :initform nil)))

    
(defun LimitCommandsVisitor.jnew_0 ()
  (let ((this (make-instance 'LimitCommandsVisitor)))
    (LimitCommandsVisitor.jinit_0 this)
    this))

(defun LimitCommandsVisitor.jinit_0 (this)
  (JR.superInit "Visitor" 0 this)
    
  (let (l_displayInfo)
    (cl-block jreturn
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_isNotSmallDisplay) (or (and (jm_isPortrait_0 l_displayInfo) (> (jm_getLastHeight_0 l_displayInfo) (slot-value (ScreenInfo.jm_getInstance_0) 'f_SMALL_WIDTH))) (and (not (jm_isPortrait_0 l_displayInfo)) (> (jm_getLastHeight_0 l_displayInfo) (slot-value (ScreenInfo.jm_getInstance_0) 'f_SMALL_HEIGHT)))))))
  this)

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this LimitCommandsVisitor) l_anyType)
  (let (l_command l_booleanFactory)
    (cl-block jreturn
        (setf l_command l_anyType)
        (setf l_booleanFactory (BooleanFactory.jm_getInstance_0))
        (if (or (or (or (JR.lexicalField this 'f_isNotSmallDisplay) (= (jm_getPriority_0 l_command) 1)) (eq l_command (slot-value (GameCommandsFactory.jm_getInstance_0) 'f_EXIT_COMMAND))) (eq l_command (slot-value (GameCommandsFactory.jm_getInstance_0) 'f_EXIT_WITHOUT_PROGRESS_COMMAND)))
            (progn
            (cl-return-from jreturn (slot-value l_booleanFactory 'f_TRUE)))
            (progn
            (cl-return-from jreturn (slot-value l_booleanFactory 'f_FALSE)))))))
(JR.inheritStatics "LimitCommandsVisitor" "Visitor")


(JR.classPackage "LimitCommandsVisitor" "org.allbinary.graphics.form.item")

