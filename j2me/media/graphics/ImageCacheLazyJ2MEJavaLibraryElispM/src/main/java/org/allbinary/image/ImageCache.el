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
  ((f_tsUtil :initform nil)
   (f_concurrentImageLoadingProcessor :initform nil)
   (f_commonStrings :initform nil)
   (f_commonSeps :initform nil)
   (f_resourceUtil :initform nil)
   (f_gameGlobalsFactory :initform nil)
   (f_gdResources :initform nil)
   (f_loadNowList :initform nil)
   (f_loadSoonList :initform nil)
   (f_loadList :initform nil)
   (f_loadAfterList :initform nil)
   (f_lock :initform nil)
   (f_firstTime :initform nil)
   (f_totalLoaded :initform 0)
   (f_progressEnded :initform nil)
   (f_hasAnyLazyAnimationFactories :initform nil)
   (f_processor :initform nil)
   (f_endProcessor :initform nil)
   (f_LOAD_IMAGE_FOR_ANIMATION :initform nil)))

(defclass ImageCache_NotHTMLProcessor (Processor)
  ())

(defun ImageCache_NotHTMLProcessor.jnew_0 ()
  (let ((this (make-instance 'ImageCache_NotHTMLProcessor)))
    (JR.rememberOuter this)
    (ImageCache_NotHTMLProcessor.jinit_0 this)
    this))

(defun ImageCache_NotHTMLProcessor.jinit_0 (this)
  (JR.superInit "Processor" 0 this)
  this)

        
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this ImageCache_NotHTMLProcessor))
  (let ()
    (cl-block jreturn
            (jm_runTask_0 (JR.lexicalField this 'f_concurrentImageLoadingProcessor)))))
(JR.inheritStatics "ImageCache_NotHTMLProcessor" "Processor")


(defclass ImageCache_NotHTMLEndProcessor (Processor)
  ())

(defun ImageCache_NotHTMLEndProcessor.jnew_0 ()
  (let ((this (make-instance 'ImageCache_NotHTMLEndProcessor)))
    (JR.rememberOuter this)
    (ImageCache_NotHTMLEndProcessor.jinit_0 this)
    this))

(defun ImageCache_NotHTMLEndProcessor.jinit_0 (this)
  (JR.superInit "Processor" 0 this)
  this)

        
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this ImageCache_NotHTMLEndProcessor))
  (let (l_progressCanvas)
    (cl-block jreturn
            (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
            (jm_endIfPaintedSinceStart_0 l_progressCanvas))))
(JR.inheritStatics "ImageCache_NotHTMLEndProcessor" "Processor")


(defclass ImageCache_HTMLEndProcessor (Processor)
  ())

(defun ImageCache_HTMLEndProcessor.jnew_0 ()
  (let ((this (make-instance 'ImageCache_HTMLEndProcessor)))
    (JR.rememberOuter this)
    (ImageCache_HTMLEndProcessor.jinit_0 this)
    this))

(defun ImageCache_HTMLEndProcessor.jinit_0 (this)
  (JR.superInit "Processor" 0 this)
  this)

        
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this ImageCache_HTMLEndProcessor))
  (let (l_size l_progressCanvas)
    (cl-block jreturn
            (setf l_size (slot-value (JR.lexicalField this 'f_gdResources) 'f_currentLayoutRequiredTotal))
            (if (= l_size 0)
                (progn
                (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
                (jm_endIfPaintedSinceStart_0 l_progressCanvas))
                (if (> (JR.lexicalField this 'f_totalLoaded) (JR.idiv l_size 12))
                (progn
                (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
                (jm_endIfPaintedSinceStart_0 l_progressCanvas)
                (setf (JR.lexicalField this 'f_endProcessor) (let ((*JR.enclosingInstance* this)) (ImageCache_NotHTMLEndProcessor.jnew_0)))))))))
(JR.inheritStatics "ImageCache_HTMLEndProcessor" "Processor")


(defclass ImageCache_FirstProcessor (Processor)
  ())

(defun ImageCache_FirstProcessor.jnew_0 ()
  (let ((this (make-instance 'ImageCache_FirstProcessor)))
    (JR.rememberOuter this)
    (ImageCache_FirstProcessor.jinit_0 this)
    this))

(defun ImageCache_FirstProcessor.jinit_0 (this)
  (JR.superInit "Processor" 0 this)
  this)

        
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this ImageCache_FirstProcessor))
  (let ()
    (cl-block jreturn
            (jm_firstProcess_0 (JR.enclosing this 'ImageCache)))))
(JR.inheritStatics "ImageCache_FirstProcessor" "Processor")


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
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_concurrentImageLoadingProcessor) (ConcurrentImageLoadingProcessor.jnew_1 this))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_resourceUtil) (ResourceUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdResources) (GDResources.jm_getInstance_0))
    (setf (slot-value this 'f_loadNowList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_loadSoonList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_loadList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_loadAfterList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_lock) (SynchObject.jnew_0))
    (setf (slot-value this 'f_firstTime) t)
    (setf (slot-value this 'f_totalLoaded) 0)
    (setf (slot-value this 'f_progressEnded) nil)
    (setf (slot-value this 'f_hasAnyLazyAnimationFactories) nil)
    (setf (slot-value this 'f_processor) (let ((*JR.enclosingInstance* this)) (ImageCache_FirstProcessor.jnew_0)))
    (setf (slot-value this 'f_endProcessor) (Processor.jm_getInstance_0))
    (setf (slot-value this 'f_LOAD_IMAGE_FOR_ANIMATION) "Load Image Animation")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_firstProcess_0) (cl-defgeneric jm_firstProcess_0 (this)))
(cl-defmethod jm_firstProcess_0 ((this ImageCache))
  (let (l_logUtil l_isHTML)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_isHTML (J2MEUtil.jm_isHTML_0))
        (if l_isHTML
            (progn
            (setf (JR.lexicalField this 'f_processor) (Processor.jm_getInstance_0))
            (setf (JR.lexicalField this 'f_endProcessor) (let ((*JR.enclosingInstance* this)) (ImageCache_HTMLEndProcessor.jnew_0))))
            (progn
            (setf (JR.lexicalField this 'f_processor) (let ((*JR.enclosingInstance* this)) (ImageCache_NotHTMLProcessor.jnew_0)))
            (setf (JR.lexicalField this 'f_endProcessor) (let ((*JR.enclosingInstance* this)) (ImageCache_NotHTMLEndProcessor.jnew_0)))
            (condition-case jcaught (progn
                (jm_runTask_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_putF_3 l_logUtil (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_METHOD_NAME)))) (t (signal (car jcaught) (cdr jcaught)))))))))))

    
(unless (fboundp 'jm_addListener_1) (cl-defgeneric jm_addListener_1 (this p1)))
(cl-defmethod jm_addListener_1 ((this ImageCache) l_renderer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_waitForLoadNow_0) (cl-defgeneric jm_waitForLoadNow_0 (this)))
(cl-defmethod jm_waitForLoadNow_0 ((this ImageCache))
  (let (l_abToGBUtil l_abCanvas)
    (cl-block jreturn
        (if (JR.lexicalField this 'f_firstTime)
            (progn
            (setf l_abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (setf l_abCanvas (slot-value l_abToGBUtil 'f_abCanvas))
            (cl-block jbreak (while (and (and (jm_isEmpty_0 (JR.lexicalField this 'f_loadNowList)) (or (not (jm_isInitialized_0 l_abCanvas)) (and (jm_isInitialized_0 l_abCanvas) (JR.lexicalField this 'f_hasAnyLazyAnimationFactories)))) (not (JR.lexicalField this 'f_progressEnded)))
                    (cl-block jcontinue
                (Thread.jm_sleep_1 120))))
            (setf (JR.lexicalField this 'f_firstTime) nil))))))

    
(unless (fboundp 'jm_loadImageForAnimation_0) (cl-defgeneric jm_loadImageForAnimation_0 (this)))
(cl-defmethod jm_loadImageForAnimation_0 ((this ImageCache))
  (let (l_lazyImageRotationAnimation l_list l_size l_progressCanvas l_isHTML)
    (cl-block jreturn
        (setf l_lazyImageRotationAnimation nil)
        (JR.withMonitor ((JR.lexicalField this 'f_lock))
            (if (jm_isEmpty_0 (JR.lexicalField this 'f_loadNowList))
                (progn
                (jm_process_0 (JR.lexicalField this 'f_endProcessor))
                (if (jm_isEmpty_0 (JR.lexicalField this 'f_loadSoonList))
                    (progn
                    (if (jm_isEmpty_0 (JR.lexicalField this 'f_loadAfterList))
                        (progn
                        (if (JR.lexicalField this 'f_firstTime)
                            (progn
                            nil)
                            (if (slot-value (JR.lexicalField this 'f_gameGlobalsFactory) 'f_newCanvas)
                            (progn
                            nil)
                            (progn
                            (jm_loadNextImage_0 this))))
                        (cl-return-from jreturn))
                        (progn
                        (setf l_lazyImageRotationAnimation (jm_get_1 (JR.lexicalField this 'f_loadAfterList) 0))
                        (if (jm_loadImageForLazyAnimation_1 this l_lazyImageRotationAnimation)
                            (progn
                            (jm_remove_1 (JR.lexicalField this 'f_loadAfterList) l_lazyImageRotationAnimation))))))
                    (progn
                    (setf l_lazyImageRotationAnimation (jm_get_1 (JR.lexicalField this 'f_loadSoonList) 0))
                    (if (jm_loadImageForLazyAnimation_1 this l_lazyImageRotationAnimation)
                        (progn
                        (jm_remove_1 (JR.lexicalField this 'f_loadSoonList) l_lazyImageRotationAnimation)))))
                (cl-return-from jreturn)))
            (setf l_lazyImageRotationAnimation (jm_get_1 (JR.lexicalField this 'f_loadNowList) 0)))
        (if (jm_loadImageForLazyAnimation_1 this l_lazyImageRotationAnimation)
            (progn
            (JR.withMonitor ((JR.lexicalField this 'f_lock))
                (jm_remove_1 (JR.lexicalField this 'f_loadNowList) l_lazyImageRotationAnimation))
            (if (/= (slot-value l_lazyImageRotationAnimation 'f_layoutIndex) 0)
                (progn
                (setf l_list (jm_getAssociated_1 this l_lazyImageRotationAnimation))
                (JR.withMonitor ((JR.lexicalField this 'f_lock))
                    (setf l_size (jm_size_0 l_list))
                    (if (> l_size 0)
                        (progn
                        (jm_addAllList_1 (JR.lexicalField this 'f_loadSoonList) l_list))))))
            (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
            (setf l_isHTML (J2MEUtil.jm_isHTML_0))
            (if (and (jm_isEmpty_0 (JR.lexicalField this 'f_loadNowList)) (or (not l_isHTML) (JR.lexicalField this 'f_firstTime)))
                (progn
                (jm_endFromInitialLazyLoadingComplete_0 l_progressCanvas))
                (progn
                (if (= (JR.rem (JR.lexicalField this 'f_totalLoaded) 10) 0)
                    (progn
                    (jm_addNormalPortion_2 l_progressCanvas 1 (JR.lexicalField this 'f_LOAD_IMAGE_FOR_ANIMATION)))))))))))

    
(unless (fboundp 'jm_loadImages_0) (cl-defgeneric jm_loadImages_0 (this)))
(cl-defmethod jm_loadImages_0 ((this ImageCache))
  (let ()
    (cl-block jreturn
        (cl-block jbreak (while (or (not (jm_isEmpty_0 (JR.lexicalField this 'f_loadList))) (not (jm_isEmpty_0 (JR.lexicalField this 'f_loadNowList))))
                (cl-block jcontinue
            (jm_loadImageForAnimations_0 this)
            (jm_loadNextImage_0 this)))))))

    
(unless (fboundp 'jm_loadImageForAnimations_0) (cl-defgeneric jm_loadImageForAnimations_0 (this)))
(cl-defmethod jm_loadImageForAnimations_0 ((this ImageCache))
  (let ()
    (cl-block jreturn
        (cl-block jbreak (while (not (jm_isEmpty_0 (JR.lexicalField this 'f_loadNowList)))
                (cl-block jcontinue
            (jm_loadImageForAnimation_0 this)))))))

    
(unless (fboundp 'jm_loadRemainingAnimations_0) (cl-defgeneric jm_loadRemainingAnimations_0 (this)))
(cl-defmethod jm_loadRemainingAnimations_0 ((this ImageCache))
  (let (l_lazyImageRotationAnimation)
    (cl-block jreturn
        (cl-block jbreak (while (or (not (jm_isEmpty_0 (JR.lexicalField this 'f_loadAfterList))) (not (jm_isEmpty_0 (JR.lexicalField this 'f_loadNowList))))
                (cl-block jcontinue
            (cl-block jbreak (while (not (jm_isEmpty_0 (JR.lexicalField this 'f_loadNowList)))
                    (cl-block jcontinue
                (jm_loadImageForAnimation_0 this))))
            (setf l_lazyImageRotationAnimation nil)
            (JR.withMonitor ((JR.lexicalField this 'f_lock))
                (if (not (jm_isEmpty_0 (JR.lexicalField this 'f_loadAfterList)))
                    (progn
                    (setf l_lazyImageRotationAnimation (jm_removeAt_1 (JR.lexicalField this 'f_loadAfterList) 0)))))
            (if (not (null l_lazyImageRotationAnimation))
                (progn
                (jm_loadImageForLazyAnimation_1 this l_lazyImageRotationAnimation)))))))))

    
(unless (fboundp 'jm_loadImageForLazyAnimation_1) (cl-defgeneric jm_loadImageForLazyAnimation_1 (this p1)))
(cl-defmethod jm_loadImageForLazyAnimation_1 ((this ImageCache) l_lazyImageRotationAnimation)
  (let (l_image)
    (cl-block jreturn
        (setf l_image (jm_getImage_0 (slot-value l_lazyImageRotationAnimation 'f_animationInterfaceFactoryInterface)))
        (if (jm_loadImage_1 this l_image)
            (progn
            (jm_setRealAnimation_0 l_lazyImageRotationAnimation)
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_loadNextImage_0) (cl-defgeneric jm_loadNextImage_0 (this)))
(cl-defmethod jm_loadNextImage_0 ((this ImageCache))
  (let (l_image)
    (cl-block jreturn
        (setf l_image nil)
        (JR.withMonitor ((JR.lexicalField this 'f_lock))
            (if (= (jm_size_0 (JR.lexicalField this 'f_loadList)) 0)
                (progn
                (cl-return-from jreturn)))
            (setf l_image (jm_removeAt_1 (JR.lexicalField this 'f_loadList) 0)))
        (jm_loadImage_1 this l_image))))

    
(unless (fboundp 'jm_loadImage_1) (cl-defgeneric jm_loadImage_1 (this p1)))
(cl-defmethod jm_loadImage_1 ((this ImageCache) l_image)
  (let (l_key l_image2)
    (cl-block jreturn
        (if (jm_isReady_0 l_image)
            (progn
            (cl-return-from jreturn t))
            (progn
            (if (not (null (jm_getImage_0 l_image)))
                (progn
                (if (jm_setReady_0 l_image)
                    (progn
                    (if (jm_isReady_0 l_image)
                        (progn
                        (setf (JR.lexicalField this 'f_totalLoaded) (JR.i32 (+ (JR.lexicalField this 'f_totalLoaded) 1)))
                        (cl-return-from jreturn t))))))
                (progn
                (setf l_key (jm_getName_0 l_image))
                (setf l_image2 (jm_creatImage_1 this l_key))
                (if (jm_isReady_0 l_image2)
                    (progn
                    (jm_init_2 this l_image l_image2)
                    (cl-return-from jreturn t))
                    (progn
                    (jm_setImage_1 l_image (jm_getImage_0 l_image2))))))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this ImageCache) l_image l_image2)
  (let ()
    (cl-block jreturn
        (jm_init_1 l_image (jm_getImage_0 l_image2)))))

    
(unless (fboundp 'jm_creatImage_1) (cl-defgeneric jm_creatImage_1 (this p1)))
(cl-defmethod jm_creatImage_1 ((this ImageCache) l_key)
  (let (l_inputStream l_image)
    (cl-block jreturn
        (setf l_inputStream (jm_getResourceAsStream_1 (JR.lexicalField this 'f_resourceUtil) l_key))
        (setf l_image (jm_createImageFromInputStream_1 (ImageFactory.jm_getInstance_0) l_inputStream))
        (jm_setName_1 l_image l_key)
        (cl-return-from jreturn l_image))))

    
(unless (fboundp 'jm_get_3) (cl-defgeneric jm_get_3 (this p1 p2 p3)))
(cl-defmethod jm_get_3 ((this ImageCache) l_caller l_width l_height)
  (let (l_foundIndex l_image)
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
            (if (> (JR.lexicalField this 'f_nextIndex) (JR.i32 (- (length (JR.lexicalField this 'f_widths)) 1)))
                (progn
                (if (= l_foundIndex (JR.i32 (- 1)))
                    (progn
                    (setf l_foundIndex (JR.lexicalField this 'f_nextIndex))
                    (setf (aref (JR.lexicalField this 'f_widths) (JR.lexicalField this 'f_nextIndex)) l_width)
                    (setf (aref (JR.lexicalField this 'f_heights) (JR.lexicalField this 'f_nextIndex)) l_height)
                    (setf (JR.lexicalField this 'f_nextIndex) (JR.i32 (+ (JR.lexicalField this 'f_nextIndex) 1)))))
                (jm_add_1 (aref (JR.lexicalField this 'f_listOfList) l_foundIndex) l_image)))))
        (cl-return-from jreturn l_image))))

    
(unless (fboundp 'jm_getWithKey_1) (cl-defgeneric jm_getWithKey_1 (this p1)))
(cl-defmethod jm_getWithKey_1 ((this ImageCache) l_key)
  (let (l_image l_inputStream)
    (cl-block jreturn
        (setf l_image (jm_getImage_1 this l_key))
        (if (eq l_image (NullImage.jstatic_NULL_IMAGE))
            (progn
            (setf l_inputStream nil)
            (condition-case jcaught (progn
                (setf l_image (jm_createImageFromInputStream_2 this l_key l_inputStream))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Exception: Trying Again After GC" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "InputStream: ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_inputStream))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET))
                (jm_gc_0 (JR.lexicalField this 'f_tsUtil))
                (jm_gc_0 (JR.lexicalField this 'f_tsUtil))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (Memory.jm_getInfo_0) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET))
                (Thread.jm_sleep_1 100)
                (setf l_image (jm_createImageFromInputStream_2 this l_key l_inputStream)))) (t (signal (car jcaught) (cdr jcaught))))))
            (jm_put_2 (JR.lexicalField this 'f_hashtable) l_key l_image)))
        (cl-return-from jreturn l_image))))

    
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

    
(unless (fboundp 'jm_createImageFromInputStream_2) (cl-defgeneric jm_createImageFromInputStream_2 (this p1 p2)))
(cl-defmethod jm_createImageFromInputStream_2 ((this ImageCache) l_key l_inputStream)
  (if (or (and l_inputStream (with-no-warnings (cl-next-method-p)) (cl-find-class 'InputStream) (not (JR.instanceOf l_inputStream 'InputStream)))) (cl-call-next-method)
  (let (l_gdLazyResources l_resourceStringArray l_size l_index l_width l_height l_image)
    (cl-block jreturn
        (setf l_gdLazyResources (GDLazyResources.jm_getInstance_0))
        (setf l_resourceStringArray (slot-value l_gdLazyResources 'f_requiredResourcesBeforeLoadingArray))
        (setf l_size (length l_resourceStringArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (if (eq l_key (aref l_resourceStringArray l_index))
                (progn
                (cl-return-from jreturn (jm_creatImage_1 this l_key)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_runTask_0 this)
        (setf l_index (jm_getIndex_1 this l_key))
        (setf l_width (aref (slot-value l_gdLazyResources 'f_imageResourceWidthArray) l_index))
        (setf l_height (aref (slot-value l_gdLazyResources 'f_imageResourceHeightArray) l_index))
        (setf l_image (jm_createImageLater_3 this l_key l_width l_height))
        (JR.withMonitor ((JR.lexicalField this 'f_lock))
            (jm_add_1 (JR.lexicalField this 'f_loadList) l_image))
        (cl-return-from jreturn l_image)))))

    
(unless (fboundp 'jm_createImageLater_3) (cl-defgeneric jm_createImageLater_3 (this p1 p2 p3)))
(cl-defmethod jm_createImageLater_3 ((this ImageCache) l_key l_width l_height)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Image.jm_createImageLater_3 l_key l_width l_height)))))

    
(unless (fboundp 'jm_getAssociated_1) (cl-defgeneric jm_getAssociated_1 (this p1)))
(cl-defmethod jm_getAssociated_1 ((this ImageCache) l_lazyImageRotationAnimation)
  (let (l_list l_lazyImageRotationAnimation2 l_size l_index l_size2)
    (cl-block jreturn
        (setf l_list (BasicArrayListD.jnew_0))
        (JR.withMonitor ((JR.lexicalField this 'f_lock))
            (setf l_lazyImageRotationAnimation2 nil)
            (setf l_size (jm_size_0 (JR.lexicalField this 'f_loadAfterList)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_lazyImageRotationAnimation2 (jm_get_1 (JR.lexicalField this 'f_loadAfterList) l_index))
                (if (= (slot-value l_lazyImageRotationAnimation2 'f_instanceId) (slot-value l_lazyImageRotationAnimation 'f_instanceId))
                    (progn
                    (jm_add_1 l_list l_lazyImageRotationAnimation2))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf l_size2 (jm_size_0 l_list))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size2)
                    (cl-block jcontinue
                (jm_remove_1 (JR.lexicalField this 'f_loadAfterList) (jm_get_1 l_list l_index)))
                    (setf l_index (JR.i32 (+ l_index 1)))))))
        (cl-return-from jreturn l_list))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this ImageCache) l_lazyImageRotationAnimation)
  (let ()
    (cl-block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_lock))
            (jm_add_1 (JR.lexicalField this 'f_loadAfterList) l_lazyImageRotationAnimation)))))

    
(unless (fboundp 'jm_insertFirst_1) (cl-defgeneric jm_insertFirst_1 (this p1)))
(cl-defmethod jm_insertFirst_1 ((this ImageCache) l_lazyImageRotationAnimation)
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (JR.lexicalField this 'f_loadNowList) l_lazyImageRotationAnimation)
            (progn
            nil)
            (progn
            (JR.withMonitor ((JR.lexicalField this 'f_lock))
                (jm_add_1 (JR.lexicalField this 'f_loadNowList) l_lazyImageRotationAnimation)
                (jm_remove_1 (JR.lexicalField this 'f_loadAfterList) l_lazyImageRotationAnimation))))
        (jm_runTask_0 this))))

    
(unless (fboundp 'jm_progressEnded_0) (cl-defgeneric jm_progressEnded_0 (this)))
(cl-defmethod jm_progressEnded_0 ((this ImageCache))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_progressEnded) t))))

    
(unless (fboundp 'jm_runTask_0) (cl-defgeneric jm_runTask_0 (this)))
(cl-defmethod jm_runTask_0 ((this ImageCache))
  (let ()
    (cl-block jreturn
        (jm_process_0 (JR.lexicalField this 'f_processor)))))

    
(unless (fboundp 'jm_initProgress_0) (cl-defgeneric jm_initProgress_0 (this)))
(cl-defmethod jm_initProgress_0 ((this ImageCache))
  (let ()
    (cl-block jreturn
        (if (JR.lexicalField this 'f_firstTime)
            (progn
            (setf (JR.lexicalField this 'f_firstTime) nil))))))

    
(unless (fboundp 'jm_isLazy_0) (cl-defgeneric jm_isLazy_0 (this)))
(cl-defmethod jm_isLazy_0 ((this ImageCache))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))
(JR.inheritStatics "ImageCache" "ImageCacheBase")


(JR.classPackage "ImageCache" "org.allbinary.image")

