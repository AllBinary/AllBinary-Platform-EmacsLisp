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
;;;; package org.allbinary.media.image.comparison.motion

(defclass MotionRectanglesImageInputOutput (JObject)
  ((f_logUtil :initform nil)
   (f_NUMBER_OF_IMAGES :initform 0)))

(JR.registerInterfaces (quote MotionRectanglesImageInputOutput) (quote (ImageIOInterface )))

    
(defun MotionRectanglesImageInputOutput.jnew_0 ()
  (let ((this (make-instance 'MotionRectanglesImageInputOutput)))
    (MotionRectanglesImageInputOutput.jinit_0 this)
    this))

(defun MotionRectanglesImageInputOutput.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_NUMBER_OF_IMAGES) 1)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_save_1) (cl-defgeneric jm_save_1 (this p1)))
(cl-defmethod jm_save_1 ((this MotionRectanglesImageInputOutput) l_frame)
  (let (l_commonStrings l_motionRectanglesResultsFrameCacheable l_motionRectangles)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_motionRectanglesResultsFrameCacheable (jm_get_1 (AllMotionRectanglesResultsCacheSingleton.jm_getInstance_0) l_frame))
        (if (not (null l_motionRectanglesResultsFrameCacheable))
            (progn
            (setf l_motionRectangles (jm_getMotionRectangles_0 l_motionRectanglesResultsFrameCacheable))
            (jm_save_2 this l_motionRectangles l_frame)
            (setf l_motionRectanglesResultsFrameCacheable (jm_get_1 (ConsolidatedMotionRectanglesResultsCacheSingleton.jm_getInstance_0) l_frame))
            (setf l_motionRectangles (jm_getMotionRectangles_0 l_motionRectanglesResultsFrameCacheable))
            (jm_save_2 this l_motionRectangles l_frame)
            (setf l_motionRectanglesResultsFrameCacheable (jm_get_1 (ConstrainedMotionRectanglesResultsCacheSingleton.jm_getInstance_0) l_frame))
            (setf l_motionRectangles (jm_getMotionRectangles_0 l_motionRectanglesResultsFrameCacheable))
            (jm_save_2 this l_motionRectangles l_frame))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "No Motion Rectangle Results for Frame: " (JR.str l_frame)) this (slot-value l_commonStrings 'f_SAVE)))))))

    
(unless (fboundp 'jm_save_2) (cl-defgeneric jm_save_2 (this p1 p2)))
(cl-defmethod jm_save_2 ((this MotionRectanglesImageInputOutput) l_motionRectangles l_frame)
  (let (l_commonStrings l_filePathStringBuffer l_filePathStringBuffer1 l_filePathStringBuffer2 l_filePathStringBuffer3 l_bufferedImageCacheables l_imageComparisonInfo l_originalBufferedImage l_bufferedImageInfo l_poolInterface l_index l_bufferedImageGraphicsArray l_rectangelList l_size l_motionRectangle l_rectangle l_index2 l_imagePersistanceUtil)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_filePathStringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_filePathStringBuffer (ImageOutputData.jstatic_SAVE_PATH))
        (jm_append_1 l_filePathStringBuffer (LongUtil.jm_fillIn_1 (jm_toString_0 l_frame)))
        (jm_append_1 l_filePathStringBuffer "_")
        (jm_append_1 l_filePathStringBuffer (jm_getName_0 l_motionRectangles))
        (setf l_filePathStringBuffer1 (StringMaker.jnew_0))
        (jm_append_1 l_filePathStringBuffer1 (jm_toString_0 l_filePathStringBuffer))
        (jm_append_1 l_filePathStringBuffer1 "_1")
        (jm_append_1 l_filePathStringBuffer1 (jm_getExtension_0 (slot-value (MediaDataFactory.jm_getInstance_0) 'f_JPG)))
        (setf l_filePathStringBuffer2 (StringMaker.jnew_0))
        (jm_append_1 l_filePathStringBuffer2 (jm_toString_0 l_filePathStringBuffer))
        (jm_append_1 l_filePathStringBuffer2 "_2")
        (jm_append_1 l_filePathStringBuffer2 (jm_getExtension_0 (slot-value (MediaDataFactory.jm_getInstance_0) 'f_JPG)))
        (setf l_filePathStringBuffer3 (StringMaker.jnew_0))
        (jm_append_1 l_filePathStringBuffer3 (jm_toString_0 l_filePathStringBuffer))
        (jm_append_1 l_filePathStringBuffer3 (jm_getExtension_0 (slot-value (MediaDataFactory.jm_getInstance_0) 'f_JPG)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Motion Image File Path 1: " (jm_toString_0 l_filePathStringBuffer1)) this (slot-value l_commonStrings 'f_SAVE))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Motion Image File Path 2: " (jm_toString_0 l_filePathStringBuffer2)) this (slot-value l_commonStrings 'f_SAVE))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Motion Image File Path 2: " (jm_toString_0 l_filePathStringBuffer3)) this (slot-value l_commonStrings 'f_SAVE))
        (setf l_bufferedImageCacheables (JR.newArray nil (JR.lexicalField this 'f_NUMBER_OF_IMAGES)))
        (setf l_imageComparisonInfo (jm_getImageComparisonResult_0 l_motionRectangles))
        (setf l_originalBufferedImage (aref (jm_getBufferedImages_0 l_imageComparisonInfo) 0))
        (setf l_bufferedImageInfo (BufferedImageInfoFactory.jm_getInstance_3 (slot-value l_imageComparisonInfo 'f_imageWidth) (slot-value l_imageComparisonInfo 'f_imageHeight) (jm_getType_0 l_originalBufferedImage)))
        (setf l_poolInterface (BufferedImagePoolSingleton.jm_getInstance_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_NUMBER_OF_IMAGES))
                (cl-block jcontinue
            (setf (aref l_bufferedImageCacheables l_index) (jm_remove_1 l_poolInterface l_bufferedImageInfo)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_setData_1 (jm_getBufferedImage_0 (aref l_bufferedImageCacheables 0)) (jm_getData_0 (aref (jm_getBufferedImages_0 l_imageComparisonInfo) 1)))
        (if (> (JR.lexicalField this 'f_NUMBER_OF_IMAGES) 1)
            (progn
            (jm_setData_1 (jm_getBufferedImage_0 (aref l_bufferedImageCacheables 1)) (jm_getData_0 (aref (jm_getBufferedImages_0 l_imageComparisonInfo) 1)))))
        (setf l_bufferedImageGraphicsArray nil)
        (setf l_bufferedImageGraphicsArray (JR.newArray nil (JR.lexicalField this 'f_NUMBER_OF_IMAGES)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_NUMBER_OF_IMAGES))
                (cl-block jcontinue
            (setf (aref l_bufferedImageGraphicsArray l_index) (jm_getGraphics_0 (jm_getBufferedImage_0 (aref l_bufferedImageCacheables l_index)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_rectangelList (jm_getVector_0 l_motionRectangles))
        (setf l_size (jm_size_0 l_rectangelList))
        (progn
            (setf l_index2 0)
            (cl-block jbreak (while (< l_index2 l_size)
                (cl-block jcontinue
            (setf l_motionRectangle (jm_get_1 l_rectangelList l_index2))
            (setf l_rectangle (jm_getRectangle_0 l_motionRectangle))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_NUMBER_OF_IMAGES))
                    (cl-block jcontinue
                (jm_setColor_1 (aref l_bufferedImageGraphicsArray l_index) (Color.jstatic_ORANGE))
                (jm_drawRect_4 (aref l_bufferedImageGraphicsArray l_index) (slot-value l_rectangle 'f_x) (slot-value l_rectangle 'f_y) (slot-value l_rectangle 'f_width) (slot-value l_rectangle 'f_height)))
                    (setf l_index (JR.i32 (+ l_index 1)))))))
                (setf l_index2 (JR.i32 (+ l_index2 1))))))
        (setf l_imagePersistanceUtil (ImagePersistanceUtil.jm_getInstance_0))
        (if (> (JR.lexicalField this 'f_NUMBER_OF_IMAGES) 1)
            (progn
            (jm_saveWithImageIO_2 l_imagePersistanceUtil (jm_toString_0 l_filePathStringBuffer1) (jm_getBufferedImage_0 (aref l_bufferedImageCacheables 1)))))
        (jm_saveWithImageIO_2 l_imagePersistanceUtil (jm_toString_0 l_filePathStringBuffer2) (jm_getBufferedImage_0 (aref l_bufferedImageCacheables 0)))
        (if (> (JR.lexicalField this 'f_NUMBER_OF_IMAGES) 2)
            (progn
            (jm_saveWithImageIO_2 l_imagePersistanceUtil (jm_toString_0 l_filePathStringBuffer3) (jm_getBufferedImage_0 (aref l_bufferedImageCacheables 2))))))))
(JR.inheritStatics "MotionRectanglesImageInputOutput" "ImageIOInterface")


(JR.classPackage "MotionRectanglesImageInputOutput" "org.allbinary.media.image.comparison.motion")

