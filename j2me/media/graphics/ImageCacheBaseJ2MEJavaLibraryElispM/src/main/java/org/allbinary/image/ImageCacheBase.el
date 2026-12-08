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

(defclass ImageCacheBase (JObject)
  ((f_logUtil :initform nil)
   (f_imageFactory :initform nil)
   (f_hashtable :initform nil)
   (f_SIZE :initform 0)
   (f_widths :initform nil)
   (f_heights :initform nil)
   (f_listOfList :initform nil)
   (f_availableListOfList :initform nil)
   (f_volume :initform 0)
   (f_nextIndex :initform 0)))

    
(defun ImageCacheBase.jnew_0 ()
  (let ((this (make-instance 'ImageCacheBase)))
    (ImageCacheBase.jinit_0 this)
    this))

(defun ImageCacheBase.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageFactory) (ImageFactory.jm_getInstance_0))
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
    (setf (slot-value this 'f_SIZE) 128)
    (setf (slot-value this 'f_widths) (JR.tagArray "I" (JR.newArray 0 (JR.lexicalField this 'f_SIZE))))
    (setf (slot-value this 'f_heights) (JR.tagArray "I" (JR.newArray 0 (JR.lexicalField this 'f_SIZE))))
    (setf (slot-value this 'f_listOfList) (JR.newArray nil (JR.lexicalField this 'f_SIZE)))
    (setf (slot-value this 'f_availableListOfList) (JR.newArray nil (JR.lexicalField this 'f_SIZE)))
    (setf (slot-value this 'f_volume) 0)
    (setf (slot-value this 'f_nextIndex) 0)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (length (JR.lexicalField this 'f_listOfList)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_listOfList) l_index) (BasicArrayListD.jnew_0)))
                (setf l_index (JR.i32 (- l_index 1))))))
        (progn
            (setf l_index (JR.i32 (- (length (JR.lexicalField this 'f_availableListOfList)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_availableListOfList) l_index) (BasicArrayListD.jnew_0)))
                (setf l_index (JR.i32 (- l_index 1))))))))
  this)

    
(unless (fboundp 'jm_getImage_1) (cl-defgeneric jm_getImage_1 (this p1)))
(cl-defmethod jm_getImage_1 ((this ImageCacheBase) l_resourceId)
  (let (l_imageCanBeNull)
    (cl-block jreturn
        (setf l_imageCanBeNull (jm_get_1 (JR.lexicalField this 'f_hashtable) l_resourceId))
        (if (null l_imageCanBeNull)
            (progn
            (cl-return-from jreturn (NullImage.jstatic_NULL_IMAGE))))
        (cl-return-from jreturn l_imageCanBeNull))))

    
(unless (fboundp 'jm_releaseAll_0) (cl-defgeneric jm_releaseAll_0 (this)))
(cl-defmethod jm_releaseAll_0 ((this ImageCacheBase))
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (length (JR.lexicalField this 'f_listOfList)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_clear_0 (aref (JR.lexicalField this 'f_availableListOfList) l_index))
            (jm_addAllList_1 (aref (JR.lexicalField this 'f_availableListOfList) l_index) (aref (JR.lexicalField this 'f_listOfList) l_index)))
                (setf l_index (JR.i32 (- l_index 1))))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "ImageCache: ") (jm_toString_0 this))) this "releaseAll"))))

    
(unless (fboundp 'jm_getIndexWH_2) (cl-defgeneric jm_getIndexWH_2 (this p1 p2)))
(cl-defmethod jm_getIndexWH_2 ((this ImageCacheBase) l_width l_height)
  (let (l_foundIndex l_size l_index)
    (cl-block jreturn
        (setf l_foundIndex (JR.i32 (- 1)))
        (setf l_size (length (JR.lexicalField this 'f_widths)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (if (and (= (aref (JR.lexicalField this 'f_widths) l_index) l_width) (= (aref (JR.lexicalField this 'f_heights) l_index) l_height))
                (progn
                (setf l_foundIndex l_index)
                (cl-return-from jreturn l_foundIndex))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_foundIndex))))

    
(unless (fboundp 'jm_getFromAvailable_3) (cl-defgeneric jm_getFromAvailable_3 (this p1 p2 p3)))
(cl-defmethod jm_getFromAvailable_3 ((this ImageCacheBase) l_foundIndex l_width l_height)
  (let (l_list)
    (cl-block jreturn
        (if (/= l_foundIndex (JR.i32 (- 1)))
            (progn
            (if (> (jm_size_0 (aref (JR.lexicalField this 'f_availableListOfList) l_foundIndex)) 0)
                (progn
                (setf l_list (aref (JR.lexicalField this 'f_availableListOfList) l_foundIndex))
                (cl-return-from jreturn (jm_removeAt_1 l_list (JR.i32 (- (jm_size_0 l_list) 1))))))))
        (cl-return-from jreturn (NullImage.jstatic_NULL_IMAGE)))))

    
(unless (fboundp 'jm_get_3) (cl-defgeneric jm_get_3 (this p1 p2 p3)))
(cl-defmethod jm_get_3 ((this ImageCacheBase) l_caller l_width l_height)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getWithKey_1) (cl-defgeneric jm_getWithKey_1 (this p1)))
(cl-defmethod jm_getWithKey_1 ((this ImageCacheBase) l_key)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_createImage_3) (cl-defgeneric jm_createImage_3 (this p1 p2 p3)))
(cl-defmethod jm_createImage_3 ((this ImageCacheBase) l_caller l_width l_height)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createImage_3 (JR.lexicalField this 'f_imageFactory) l_caller l_width l_height)))))

    
(unless (fboundp 'jm_createImageFromInputStream_2) (cl-defgeneric jm_createImageFromInputStream_2 (this p1 p2)))
(cl-defmethod jm_createImageFromInputStream_2 ((this ImageCacheBase) l_key l_inputStream)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createImageFromInputStream_2 (JR.lexicalField this 'f_imageFactory) l_key l_inputStream)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this ImageCacheBase))
  (let (l_stringBuffer l_width l_height l_total l_totalAvailable l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (progn
            (setf l_index (JR.i32 (- (JR.lexicalField this 'f_nextIndex) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_width (aref (JR.lexicalField this 'f_widths) l_index))
            (setf l_height (aref (JR.lexicalField this 'f_heights) l_index))
            (setf l_total (jm_size_0 (aref (JR.lexicalField this 'f_listOfList) l_index)))
            (setf l_totalAvailable (jm_size_0 (aref (JR.lexicalField this 'f_availableListOfList) l_index)))
            (jm_append_1 l_stringBuffer " w: ")
            (jm_appendint_1 l_stringBuffer l_width)
            (jm_append_1 l_stringBuffer " h: ")
            (jm_appendint_1 l_stringBuffer l_height)
            (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
            (jm_append_1 l_stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_TOTAL_LABEL))
            (jm_appendint_1 l_stringBuffer l_total)
            (jm_append_1 l_stringBuffer " available: ")
            (jm_appendint_1 l_stringBuffer l_totalAvailable))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getHashtableP_0) (cl-defgeneric jm_getHashtableP_0 (this)))
(cl-defmethod jm_getHashtableP_0 ((this ImageCacheBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_hashtable)))))

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this ImageCacheBase) l_image)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_initProgress_0) (cl-defgeneric jm_initProgress_0 (this)))
(cl-defmethod jm_initProgress_0 ((this ImageCacheBase))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "ImageCacheBase" "org.allbinary.image")

