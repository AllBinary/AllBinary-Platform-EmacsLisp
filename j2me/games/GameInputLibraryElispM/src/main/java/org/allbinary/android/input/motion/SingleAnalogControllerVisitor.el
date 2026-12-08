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
;;;; package org.allbinary.android.input.motion

(defclass SingleAnalogControllerVisitor (AnalogControllerVisitor)
  ((f_playerInputId :initform 0)))

    
(defun SingleAnalogControllerVisitor.jnew_1 (l_playerInputId)
  (let ((this (make-instance 'SingleAnalogControllerVisitor)))
    (SingleAnalogControllerVisitor.jinit_1 this l_playerInputId)
    this))

(defun SingleAnalogControllerVisitor.jinit_1 (this l_playerInputId)
  (JR.superInit "AnalogControllerVisitor" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_playerInputId) l_playerInputId)))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this SingleAnalogControllerVisitor) l_allbinaryLayerManager l_analogLocationInputProcessor)
  (if (or (and l_allbinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allbinaryLayerManager 'AllBinaryLayerManager))) (and l_analogLocationInputProcessor (with-no-warnings (cl-next-method-p)) (cl-find-class 'AnalogLocationInputProcessor) (not (JR.instanceOf l_analogLocationInputProcessor 'AnalogLocationInputProcessor)))) (cl-call-next-method)
  (let (l_analogLocationInput)
    (cl-block jreturn
        (setf l_analogLocationInput (jm_getInstanceForPlayer_1 (AnalogLocationInputFactory.jm_getInstance_0) (JR.lexicalField this 'f_playerInputId)))
        (jm_process_2 l_analogLocationInputProcessor l_allbinaryLayerManager l_analogLocationInput)))))
(JR.inheritStatics "SingleAnalogControllerVisitor" "AnalogControllerVisitor")


(JR.classPackage "SingleAnalogControllerVisitor" "org.allbinary.android.input.motion")

