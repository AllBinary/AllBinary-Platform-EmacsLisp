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
;;;; package org.allbinary.input.automation.module.generic

(defclass GenericInputAutomationWorker (AbstractInputAutomationWorker)
  ((f_logUtil :initform nil)
   (f_PROCESS_DATA_WORKER_RESULTS :initform nil)
   (f_lastFrame :initform nil)
   (f_frame :initform nil)
   (f_genericProfile :initform nil)))

    
(defun GenericInputAutomationWorker.jnew_4 (l_inputAutomationActionInterface l_genericProfile l_motionRectangleConstraintsInterface l_imageComparatorConstraintsInterface)
  (let ((this (make-instance 'GenericInputAutomationWorker)))
    (GenericInputAutomationWorker.jinit_4 this l_inputAutomationActionInterface l_genericProfile l_motionRectangleConstraintsInterface l_imageComparatorConstraintsInterface)
    this))

(defun GenericInputAutomationWorker.jinit_4 (this l_inputAutomationActionInterface l_genericProfile l_motionRectangleConstraintsInterface l_imageComparatorConstraintsInterface)
  (let (l_vector l_size l_genericProfileDataWorkerType l_index)
    (cl-block jreturn
        (progn (JR.superInit "AbstractInputAutomationWorker" 1 this l_inputAutomationActionInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_PROCESS_DATA_WORKER_RESULTS) "processDataWorkerResults")
    (setf (slot-value this 'f_lastFrame) (JR.i32 (- 1)))
    
     nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (jm_setCaptureWorker_1 this (GenericProfileCaptureWorkerFactory.jm_getInstance_1 l_genericProfile))
        (jm_setInputAutomationActionInterface_1 this l_inputAutomationActionInterface)
        (jm_setImageComparisonWorker_1 this (ImageComparisonWorker.jnew_1 l_imageComparatorConstraintsInterface))
        (jm_setMotionRectanglesWorker_1 this (MotionRectanglesWorker.jnew_1 l_motionRectangleConstraintsInterface))
        (jm_setGenericProfile_1 this l_genericProfile)
        (setf l_vector (jm_getGenericProfileDataWorkerTypeVector_0 (jm_getGenericProfile_0 this)))
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_genericProfileDataWorkerType (jm_get_1 l_vector l_index))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Adding Listener: " (JR.str l_genericProfileDataWorkerType)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (if (eq l_genericProfileDataWorkerType (GenericProfileDataWorkerType.jstatic_COMPARISON))
                (progn
                (jm_addListenerInterface_1 (jm_getCaptureWorker_0 this) (jm_getImageComparisonWorker_0 this)))
                (if (eq l_genericProfileDataWorkerType (GenericProfileDataWorkerType.jstatic_MOTION))
                (progn
                (jm_addListenerInterface_1 (jm_getImageComparisonWorker_0 this) (jm_getMotionRectanglesWorker_0 this))))))
                (setf l_index (JR.i32 (+ l_index 1))))))))
  this)

    
(unless (fboundp 'jm_processDataWorkerResults_0) (cl-defgeneric jm_processDataWorkerResults_0 (this)))
(cl-defmethod jm_processDataWorkerResults_0 ((this GenericInputAutomationWorker))
  (let (l_cacheInterface l_keyArray l_hashMap l_set l_actionNameArray l_size l_actionNameString l_genericProfileAction l_genericProfileActionScript l_vector l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (JR.lexicalField this 'f_PROCESS_DATA_WORKER_RESULTS))
        (jm_waitForDataWorkers_0 this)
        (setf l_cacheInterface (CapturedBufferedImagesCacheSingleton.jm_getInstance_0))
        (setf l_keyArray (jm_toArray_0 (jm_keySet_0 l_cacheInterface)))
        (if (> (length l_keyArray) 0)
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Image Available" this (JR.lexicalField this 'f_PROCESS_DATA_WORKER_RESULTS))
            (jm_setFrame_1 this (aref l_keyArray (JR.i32 (- (length l_keyArray) 1))))
            (if (> (jm_getFrame_0 this) (JR.lexicalField this 'f_lastFrame))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Processing new frame: " (JR.str (jm_getFrame_0 this))) this (JR.lexicalField this 'f_PROCESS_DATA_WORKER_RESULTS))
                (setf l_hashMap (jm_getHashMap_0 (jm_getGenericProfileActions_0 (jm_getGenericProfile_0 this))))
                (setf l_set (jm_keySet_0 l_hashMap))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat "Processing " (JR.str (jm_size_0 l_set))) "Actions") this (JR.lexicalField this 'f_PROCESS_DATA_WORKER_RESULTS))
                (setf l_actionNameArray (jm_toArray_0 l_set))
                (setf l_size (length l_actionNameArray))
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_size)
                        (cl-block jcontinue
                    (setf l_actionNameString (aref l_actionNameArray l_index))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Processing Action: " l_actionNameString) this (JR.lexicalField this 'f_PROCESS_DATA_WORKER_RESULTS))
                    (setf l_genericProfileAction (jm_get_1 l_hashMap l_actionNameString))
                    (setf l_genericProfileActionScript (jm_getGenericProfileActionScript_0 l_genericProfileAction))
                    (setf l_vector (jm_getProfileActionConditionInterfaceVector_0 l_genericProfileActionScript))
                    (CaptureWorkerUtil.jm_processProfileActionConditions_2 l_vector (jm_getFrame_0 this)))
                        (setf l_index (JR.i32 (+ l_index 1))))))
                (setf (JR.lexicalField this 'f_lastFrame) (jm_getFrame_0 this)))))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Image Not Available" this (JR.lexicalField this 'f_PROCESS_DATA_WORKER_RESULTS)))))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this GenericInputAutomationWorker))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
        (jm_startDataWorkers_0 this)
        (jm_processDataWorkerResults_0 this))))

    
(unless (fboundp 'jm_getGenericProfile_0) (cl-defgeneric jm_getGenericProfile_0 (this)))
(cl-defmethod jm_getGenericProfile_0 ((this GenericInputAutomationWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_genericProfile)))))

    
(unless (fboundp 'jm_setGenericProfile_1) (cl-defgeneric jm_setGenericProfile_1 (this p1)))
(cl-defmethod jm_setGenericProfile_1 ((this GenericInputAutomationWorker) l_genericProfile)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_genericProfile) l_genericProfile))))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this GenericInputAutomationWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_frame)))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this GenericInputAutomationWorker) l_frame)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_frame) l_frame))))
(JR.inheritStatics "GenericInputAutomationWorker" "AbstractInputAutomationWorker")


(JR.classPackage "GenericInputAutomationWorker" "org.allbinary.input.automation.module.generic")

