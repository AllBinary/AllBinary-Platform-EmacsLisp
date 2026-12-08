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
;;;; package org.allbinary.input.automation.module.game.test

(defclass TestInputAutomationCaptureWorker (AbstractInputAutomationWorker)
  ((f_logUtil :initform nil)
   (f_genericProfileActions :initform nil)
   (f_MESSAGE :initform nil)
   (f_PROCESS_DATA_WORKER_RESULTS :initform nil)
   (f_IMAGE_AVAILABLE_SO_PROCESSING :initform nil)
   (f_IMAGE_NOT_AVAILABLE :initform nil)))

    
(defun TestInputAutomationCaptureWorker.jnew_4 (l_inputAutomationActionInterface l_genericProfileActions l_imageComparatorConstraintsInterface l_motionRectangleConstraintsInterface)
  (let ((this (make-instance 'TestInputAutomationCaptureWorker)))
    (TestInputAutomationCaptureWorker.jinit_4 this l_inputAutomationActionInterface l_genericProfileActions l_imageComparatorConstraintsInterface l_motionRectangleConstraintsInterface)
    this))

(defun TestInputAutomationCaptureWorker.jinit_4 (this l_inputAutomationActionInterface l_genericProfileActions l_imageComparatorConstraintsInterface l_motionRectangleConstraintsInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbstractInputAutomationWorker" 1 this l_inputAutomationActionInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_MESSAGE) "GenericInputAutomationCaptureWorker")
    (setf (slot-value this 'f_PROCESS_DATA_WORKER_RESULTS) "processDataWorkerResults")
    (setf (slot-value this 'f_IMAGE_AVAILABLE_SO_PROCESSING) "Image Available so processing")
    (setf (slot-value this 'f_IMAGE_NOT_AVAILABLE) "Image Not Available") nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_MESSAGE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (jm_setGenericProfileActions_1 this l_genericProfileActions)))
  this)

    
(unless (fboundp 'jm_processDataWorkerResults_0) (cl-defgeneric jm_processDataWorkerResults_0 (this)))
(cl-defmethod jm_processDataWorkerResults_0 ((this TestInputAutomationCaptureWorker))
  (let (l_cacheInterface l_anyType l_hashMap l_set l_actionNameArray l_size l_actionNameString l_genericProfileAction l_genericProfileActionScript l_vector l_index)
    (cl-block jreturn
        (setf l_cacheInterface (CapturedBufferedImagesCacheSingleton.jm_getInstance_0))
        (if (> (jm_size_0 (jm_keySet_0 l_cacheInterface)) 0)
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_IMAGE_AVAILABLE_SO_PROCESSING) this (JR.lexicalField this 'f_PROCESS_DATA_WORKER_RESULTS))
            (setf l_anyType (aref (jm_toArray_0 (jm_keySet_0 l_cacheInterface)) 0))
            (setf l_hashMap (jm_getHashMap_0 (jm_getGenericProfileActions_0 this)))
            (setf l_set (jm_keySet_0 l_hashMap))
            (setf l_actionNameArray (jm_toArray_0 l_set))
            (setf l_size (length l_actionNameArray))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_actionNameString (aref l_actionNameArray l_index))
                (setf l_genericProfileAction (jm_get_1 l_hashMap l_actionNameString))
                (setf l_genericProfileActionScript (jm_getGenericProfileActionScript_0 l_genericProfileAction))
                (setf l_vector (jm_getProfileActionConditionInterfaceVector_0 l_genericProfileActionScript)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_get_1 l_cacheInterface l_anyType))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_IMAGE_NOT_AVAILABLE) this (JR.lexicalField this 'f_PROCESS_DATA_WORKER_RESULTS)))))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this TestInputAutomationCaptureWorker))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
        (jm_startDataWorkers_0 this)
        (jm_processDataWorkerResults_0 this))))

    
(unless (fboundp 'jm_getGenericProfileActions_0) (cl-defgeneric jm_getGenericProfileActions_0 (this)))
(cl-defmethod jm_getGenericProfileActions_0 ((this TestInputAutomationCaptureWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_genericProfileActions)))))

    
(unless (fboundp 'jm_setGenericProfileActions_1) (cl-defgeneric jm_setGenericProfileActions_1 (this p1)))
(cl-defmethod jm_setGenericProfileActions_1 ((this TestInputAutomationCaptureWorker) l_genericProfileActions)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_genericProfileActions) l_genericProfileActions))))
(JR.inheritStatics "TestInputAutomationCaptureWorker" "AbstractInputAutomationWorker")


(JR.classPackage "TestInputAutomationCaptureWorker" "org.allbinary.input.automation.module.game.test")

