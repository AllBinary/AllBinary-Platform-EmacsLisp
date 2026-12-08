;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.media.image

(defclass ImageWaitCompleteUtil (ImageCompleteUtil)
  ((f_logUtil :initform nil)
   (f_timeDelayHelper :initform nil)
   (f_allTimeDelayHelper :initform nil)))

    
(defun ImageWaitCompleteUtil.jnew_0 ()
  (let ((this (make-instance 'ImageWaitCompleteUtil)))
    (ImageWaitCompleteUtil.jinit_0 this)
    this))

(defun ImageWaitCompleteUtil.jinit_0 (this)
  (JR.superInit "ImageCompleteUtil" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 18000))
    (setf (slot-value this 'f_allTimeDelayHelper) (TimeDelayHelper.jnew_1 120000))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_waitForImage_2) (cl-defgeneric jm_waitForImage_2 (this p1 p2)))
(cl-defmethod jm_waitForImage_2 ((this ImageWaitCompleteUtil) l_image l_name)
  (if (or (and l_image (with-no-warnings (cl-next-method-p)) (cl-find-class 'Image) (not (JR.instanceOf l_image 'Image)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setStartTimeTNT_0 (JR.lexicalField this 'f_timeDelayHelper))
        (jm_waitForATime_3 this l_image l_name (JR.lexicalField this 'f_timeDelayHelper))))))

    
(unless (fboundp 'jm_handleTimeout_1) (cl-defgeneric jm_handleTimeout_1 (this p1)))
(cl-defmethod jm_handleTimeout_1 ((this ImageWaitCompleteUtil) l_name)
  (let ()
    (cl-block jreturn
        (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_timeDelayHelper))
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat "isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " l_name))))))))

    
(unless (fboundp 'jm_waitForATime_3) (cl-defgeneric jm_waitForATime_3 (this p1 p2 p3)))
(cl-defmethod jm_waitForATime_3 ((this ImageWaitCompleteUtil) l_image l_name l_timeDelayHelper)
  (if (or (and l_image (with-no-warnings (cl-next-method-p)) (cl-find-class 'Image) (not (JR.instanceOf l_image 'Image))) (and l_timeDelayHelper (with-no-warnings (cl-next-method-p)) (cl-find-class 'TimeDelayHelper) (not (JR.instanceOf l_timeDelayHelper 'TimeDelayHelper)))) (cl-call-next-method)
  (let (l_playnImage l_playnCoreImage)
    (cl-block jreturn
        (setf l_playnImage l_image)
        (setf l_playnCoreImage (jm_getImage_0 l_playnImage))
        (cl-block jbreak (while (or (not (jm_isReady_0 l_playnCoreImage)) (<= (JR.i32 (+ (jm_width_0 l_playnCoreImage) (jm_height_0 l_playnCoreImage))) 0))
                (cl-block jcontinue
            (if (jm_isTimeTNT_0 l_timeDelayHelper)
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " l_name))))))))
        (if (not (jm_isReady_0 l_image))
            (progn
            (jm_init_1 l_image (jm_getImage_0 l_image))))))))

    
(unless (fboundp 'jm_waitForAll_0) (cl-defgeneric jm_waitForAll_0 (this)))
(cl-defmethod jm_waitForAll_0 ((this ImageWaitCompleteUtil))
  (let (l_hashtable l_objectArray l_size l_index)
    (cl-block jreturn
        (jm_setStartTimeTNT_0 (JR.lexicalField this 'f_allTimeDelayHelper))
        (setf l_hashtable (jm_getHashtableP_0 (GameFeatureImageCacheFactory.jm_getInstance_0)))
        (setf l_objectArray (jm_getKeysAsArray_1 (HashtableUtil.jm_getInstance_0) l_hashtable))
        (setf l_size (length l_objectArray))
        (PreLogUtil.jm_put_3 (JR.concat "Image Total: " (JR.str l_size)) this "waitForAll")
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_waitForATime_3 this (jm_get_1 l_hashtable (aref l_objectArray l_index)) (aref l_objectArray l_index) (JR.lexicalField this 'f_allTimeDelayHelper)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))
(JR.inheritStatics "ImageWaitCompleteUtil" "ImageCompleteUtil")


(JR.classPackage "ImageWaitCompleteUtil" "org.allbinary.media.image")

