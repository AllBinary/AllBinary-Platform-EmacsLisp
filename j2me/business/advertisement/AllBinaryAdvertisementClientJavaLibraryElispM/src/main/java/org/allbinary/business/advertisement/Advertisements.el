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
;;;; package org.allbinary.business.advertisement

(defclass Advertisements (JObject)
  ((f_bannerList :initform nil)
   (f_pageList :initform nil)
   (f_myRandomFactory :initform nil)))

(defun Advertisements.jnew_0 ()
  (let ((this (make-instance 'Advertisements)))
    (Advertisements.jinit_0 this)
    this))

(defun Advertisements.jinit_0 (this)
    (setf (slot-value this 'f_bannerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_pageList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_myRandomFactory) (MyRandomFactory.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_addPage_1) (cl-defgeneric jm_addPage_1 (this p1)))
(cl-defmethod jm_addPage_1 ((this Advertisements) l_advertisementProcessorInterface)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_pageList) l_advertisementProcessorInterface))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_pageList) l_advertisementProcessorInterface))))))

    
(unless (fboundp 'jm_startRandomPage_0) (cl-defgeneric jm_startRandomPage_0 (this)))
(cl-defmethod jm_startRandomPage_0 ((this Advertisements))
  (let (l_size l_random l_advertisementProcessorInterface)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_pageList)))
        (if (> l_size 0)
            (progn
            (setf l_random (jm_getAbsoluteNextInt_1 (JR.lexicalField this 'f_myRandomFactory) l_size))
            (setf l_advertisementProcessorInterface (aref (slot-value (JR.lexicalField this 'f_pageList) 'f_objectArray) l_random))
            (jm_start_0 l_advertisementProcessorInterface))))))

    
(unless (fboundp 'jm_processRandomPage_0) (cl-defgeneric jm_processRandomPage_0 (this)))
(cl-defmethod jm_processRandomPage_0 ((this Advertisements))
  (let (l_size l_random l_advertisementProcessorInterface)
    (cl-block jreturn
        (if (jm_isLocked_0 (LockedUtil.jm_getInstance_0))
            (progn
            (setf l_size (jm_size_0 (JR.lexicalField this 'f_pageList)))
            (if (> l_size 0)
                (progn
                (setf l_random (jm_getAbsoluteNextInt_1 (JR.lexicalField this 'f_myRandomFactory) l_size))
                (setf l_advertisementProcessorInterface (aref (slot-value (JR.lexicalField this 'f_pageList) 'f_objectArray) l_random))
                (jm_process_0 l_advertisementProcessorInterface))))))))

    
(unless (fboundp 'jm_stopAllPage_0) (cl-defgeneric jm_stopAllPage_0 (this)))
(cl-defmethod jm_stopAllPage_0 ((this Advertisements))
  (let (l_advertisementProcessorInterface l_index)
    (cl-block jreturn
        (progn
            (setf l_index (jm_size_0 (JR.lexicalField this 'f_pageList)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_advertisementProcessorInterface (aref (slot-value (JR.lexicalField this 'f_pageList) 'f_objectArray) l_index))
            (jm_stop_0 l_advertisementProcessorInterface))))))))

    
(unless (fboundp 'jm_addBanner_1) (cl-defgeneric jm_addBanner_1 (this p1)))
(cl-defmethod jm_addBanner_1 ((this Advertisements) l_advertisementProcessorInterface)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_bannerList) l_advertisementProcessorInterface))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_bannerList) l_advertisementProcessorInterface))))))

    
(unless (fboundp 'jm_startAll_0) (cl-defgeneric jm_startAll_0 (this)))
(cl-defmethod jm_startAll_0 ((this Advertisements))
  (let (l_advertisementProcessorInterface l_index)
    (cl-block jreturn
        (progn
            (setf l_index (jm_size_0 (JR.lexicalField this 'f_bannerList)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_advertisementProcessorInterface (aref (slot-value (JR.lexicalField this 'f_bannerList) 'f_objectArray) l_index))
            (jm_start_0 l_advertisementProcessorInterface))))))))

    
(unless (fboundp 'jm_stopAllBanner_0) (cl-defgeneric jm_stopAllBanner_0 (this)))
(cl-defmethod jm_stopAllBanner_0 ((this Advertisements))
  (let (l_advertisementProcessorInterface l_index)
    (cl-block jreturn
        (progn
            (setf l_index (jm_size_0 (JR.lexicalField this 'f_bannerList)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_advertisementProcessorInterface (aref (slot-value (JR.lexicalField this 'f_bannerList) 'f_objectArray) l_index))
            (jm_stop_0 l_advertisementProcessorInterface))))))))

    
(unless (fboundp 'jm_getBanner_1) (cl-defgeneric jm_getBanner_1 (this p1)))
(cl-defmethod jm_getBanner_1 ((this Advertisements) l_index)
  (let (l_advertisementProcessorInterface)
    (cl-block jreturn
        (setf l_advertisementProcessorInterface (aref (slot-value (JR.lexicalField this 'f_bannerList) 'f_objectArray) l_index))
        (cl-return-from jreturn l_advertisementProcessorInterface))))

    
(unless (fboundp 'jm_stopAll_0) (cl-defgeneric jm_stopAll_0 (this)))
(cl-defmethod jm_stopAll_0 ((this Advertisements))
  (let ()
    (cl-block jreturn
        (jm_stopAllBanner_0 this)
        (jm_stopAllPage_0 this))))


(JR.classPackage "Advertisements" "org.allbinary.business.advertisement")

