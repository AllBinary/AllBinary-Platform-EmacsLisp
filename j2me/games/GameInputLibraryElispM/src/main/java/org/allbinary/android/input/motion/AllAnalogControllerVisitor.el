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

(defclass AllAnalogControllerVisitor (AnalogControllerVisitor)
  ())

(defun AllAnalogControllerVisitor.jnew_0 ()
  (let ((this (make-instance 'AllAnalogControllerVisitor)))
    (AllAnalogControllerVisitor.jinit_0 this)
    this))

(defun AllAnalogControllerVisitor.jinit_0 (this)
  (JR.superInit "AnalogControllerVisitor" 0 this)
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this AllAnalogControllerVisitor) l_allbinaryLayerManager l_analogLocationInputProcessor)
  (if (or (and l_allbinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allbinaryLayerManager 'AllBinaryLayerManager))) (and l_analogLocationInputProcessor (with-no-warnings (cl-next-method-p)) (cl-find-class 'AnalogLocationInputProcessor) (not (JR.instanceOf l_analogLocationInputProcessor 'AnalogLocationInputProcessor)))) (cl-call-next-method)
  (let (l_analogLocationInputList l_analogLocationInput l_index)
    (cl-block jreturn
        (setf l_analogLocationInputList (jm_getList_0 (AnalogLocationInputFactory.jm_getInstance_0)))
        (setf l_analogLocationInput nil)
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_analogLocationInputList) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_analogLocationInput (jm_get_1 l_analogLocationInputList l_index))
            (jm_process_2 l_analogLocationInputProcessor l_allbinaryLayerManager l_analogLocationInput))
                (setf l_index (JR.i32 (- l_index 1))))))))))
(JR.inheritStatics "AllAnalogControllerVisitor" "AnalogControllerVisitor")


(JR.classPackage "AllAnalogControllerVisitor" "org.allbinary.android.input.motion")

