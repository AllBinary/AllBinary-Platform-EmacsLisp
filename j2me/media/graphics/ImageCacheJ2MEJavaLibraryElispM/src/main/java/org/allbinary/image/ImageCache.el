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
;;;; package org.allbinary.image

(defclass ImageCache (ImageCacheBase)
  ((f_commonStrings :initform nil)
   (f_tsUtil :initform nil)))

(defvar ImageCache.jcell_NULL_IMAGE_CACHE :jnone)
(defun ImageCache.jstatic_NULL_IMAGE_CACHE ()
  (when (eq ImageCache.jcell_NULL_IMAGE_CACHE :jnone) (setq ImageCache.jcell_NULL_IMAGE_CACHE nil) (setq ImageCache.jcell_NULL_IMAGE_CACHE (ImageCache.jnew_0)))
  ImageCache.jcell_NULL_IMAGE_CACHE)
(defun ImageCache.jset_NULL_IMAGE_CACHE (value) (setq ImageCache.jcell_NULL_IMAGE_CACHE value))
(gv-define-simple-setter ImageCache.jstatic_NULL_IMAGE_CACHE ImageCache.jset_NULL_IMAGE_CACHE)

    
(defun ImageCache.jnew_0 ()
  (let ((this (make-instance 'ImageCache)))
    (ImageCache.jinit_0 this)
    this))

(defun ImageCache.jinit_0 (this)
  (JR.superInit "ImageCacheBase" 0 this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_addListener_1) (cl-defgeneric jm_addListener_1 (this p1)))
(cl-defmethod jm_addListener_1 ((this ImageCache) l_renderer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getIndex_1) (cl-defgeneric jm_getIndex_1 (this p1)))
(cl-defmethod jm_getIndex_1 ((this ImageCache) l_key)
  (let (l_gdResources l_resourceStringArray l_size l_index)
    (cl-block jreturn
        (setf l_gdResources (GDResources.jm_getInstance_0))
        (setf l_resourceStringArray (slot-value l_gdResources 'f_resourceStringArray))
        (setf l_size (length l_resourceStringArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (if (eq (aref l_resourceStringArray l_index) l_key)
                (progn
                (cl-return-from jreturn l_index))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "unable to find key: ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_key))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_get_3) (cl-defgeneric jm_get_3 (this p1 p2 p3)))
(cl-defmethod jm_get_3 ((this ImageCache) l_caller l_width l_height)
  (let (l_foundIndex l_image l_widths)
    (cl-block jreturn
        (setf l_foundIndex (jm_getIndexWH_2 this l_width l_height))
        (setf l_image (jm_getFromAvailable_3 this l_foundIndex l_width l_height))
        (if (eq l_image (NullImage.jstatic_NULL_IMAGE))
            (progn
            (setf (JR.lexicalField this 'f_volume) (JR.i32 (+ (JR.lexicalField this 'f_volume) (JR.i32 (* l_width l_height)))))
            (if (> (JR.lexicalField this 'f_volume) 32000)
                (progn
                (jm_gc_0 (JR.lexicalField this 'f_tsUtil))
                (setf (JR.lexicalField this 'f_volume) 0)))
            (setf l_image (jm_createImage_3 this l_caller l_width l_height))
            (setf l_widths (JR.lexicalField this 'f_widths))
            (if (> (JR.lexicalField this 'f_nextIndex) (JR.i32 (- (length l_widths) 1)))
                (progn
                (if (= l_foundIndex (JR.i32 (- 1)))
                    (progn
                    (setf l_foundIndex (JR.lexicalField this 'f_nextIndex))
                    (setf (aref l_widths (JR.lexicalField this 'f_nextIndex)) l_width)
                    (setf (aref (JR.lexicalField this 'f_heights) (JR.lexicalField this 'f_nextIndex)) l_height)
                    (setf (JR.lexicalField this 'f_nextIndex) (JR.i32 (+ (JR.lexicalField this 'f_nextIndex) 1)))))
                (jm_add_1 (aref (JR.lexicalField this 'f_listOfList) l_foundIndex) l_image)))))
        (cl-return-from jreturn l_image))))

    
(unless (fboundp 'jm_getWithKey_1) (cl-defgeneric jm_getWithKey_1 (this p1)))
(cl-defmethod jm_getWithKey_1 ((this ImageCache) l_key)
  (let (l_image l_resourceUtil l_resourceInputStream)
    (cl-block jreturn
        (setf l_image (jm_getImage_1 this l_key))
        (if (eq l_image (NullImage.jstatic_NULL_IMAGE))
            (progn
            (setf l_resourceUtil (ResourceUtil.jm_getInstance_0))
            (setf l_resourceInputStream (jm_getResourceAsStream_1 l_resourceUtil l_key))
            (if (null l_resourceInputStream)
                (progn
                (JR.throw (JR.newException "RuntimeException" (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Image resource is not available for key: ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_key)))))))
            (condition-case jcaught (progn
                (setf l_image (jm_createImageFromInputStream_2 this l_key l_resourceInputStream))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Exception: Trying Again After GC" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "InputStream: ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_resourceInputStream))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET))
                (jm_gc_0 (JR.lexicalField this 'f_tsUtil))
                (jm_gc_0 (JR.lexicalField this 'f_tsUtil))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (Memory.jm_getInfo_0) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET))
                (Thread.jm_sleep_1 100)
                (setf l_image (jm_createImageFromInputStream_2 this l_key l_resourceInputStream)))) (t (signal (car jcaught) (cdr jcaught))))))
            (if (J2MEUtil.jm_isHTML_0)
                (progn
                nil)
                (progn
                (jm_close_0 l_resourceInputStream)))
            (jm_put_2 (JR.lexicalField this 'f_hashtable) l_key l_image)))
        (cl-return-from jreturn l_image))))

    
(unless (fboundp 'jm_loadImageForAnimation_0) (cl-defgeneric jm_loadImageForAnimation_0 (this)))
(cl-defmethod jm_loadImageForAnimation_0 ((this ImageCache))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_progressEnded_0) (cl-defgeneric jm_progressEnded_0 (this)))
(cl-defmethod jm_progressEnded_0 ((this ImageCache))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_runTask_0) (cl-defgeneric jm_runTask_0 (this)))
(cl-defmethod jm_runTask_0 ((this ImageCache))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isLazy_0) (cl-defgeneric jm_isLazy_0 (this)))
(cl-defmethod jm_isLazy_0 ((this ImageCache))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "ImageCache" "ImageCacheBase")


(JR.classPackage "ImageCache" "org.allbinary.image")

